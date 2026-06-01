#!/bin/bash

echo "=== VideoParser 部署脚本 ==="
echo ""

if [ -z "$1" ]; then
  echo "请提供GitHub仓库地址作为参数"
  echo "示例: sh deploy.sh https://github.com/yourusername/yourrepo.git"
  exit 1
fi

REPO_URL=$1

echo "1. 构建项目..."
npm run build

if [ $? -ne 0 ]; then
  echo "构建失败！"
  exit 1
fi

echo "构建成功！"
echo ""

echo "2. 切换到gh-pages分支..."
git checkout -b gh-pages 2>/dev/null || git checkout gh-pages

echo ""
echo "3. 将dist目录内容复制到根目录..."
rm -rf ./*
cp -r dist/* .
rm -rf dist/

echo ""
echo "4. 提交并推送..."
git add -A
git commit -m "Deploy to GitHub Pages"
git push -f $REPO_URL gh-pages

echo ""
echo "部署完成！"
echo "请确保："
echo "1. 已在public/CNAME文件中配置你的域名"
echo "2. 已在腾讯云DNS中配置CNAME记录指向 yourusername.github.io"
echo "3. 在GitHub仓库设置中启用GitHub Pages"