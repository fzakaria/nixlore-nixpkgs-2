From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidrome: 0.48.0 -> 0.49.1
Date: Wed, 01 Feb 2023 21:39:37 +0000
Message-ID: <213681.c1412769616@nixpkgs.nixlore.dev>
In-Reply-To: <213681@nixpkgs.nixlore.dev>
References: <213681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213681#issuecomment-1412769616
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The branch now has a working build, but it requires updates to `prefetch-npm-deps`, that are not yet avilable on master.

```
❯ du -sh /nix/store/5ayi8xpvlg8sslwbriaj15ssqixchmdg-navidrome-ui-0.49.0
19M	/nix/store/5ayi8xpvlg8sslwbriaj15ssqixchmdg-navidrome-ui-0.49.0
❯ ls -lh /nix/store/5ayi8xpvlg8sslwbriaj15ssqixchmdg-navidrome-ui-0.49.0
total 216K
dr-xr-xr-x 1 root root   14  1. Jan 1970  3rdparty
-r--r--r-- 7 root root 9.7K  1. Jan 1970  android-chrome-192x192.png
-r--r--r-- 5 root root  30K  1. Jan 1970  android-chrome-512x512.png
-r--r--r-- 5 root root 5.2K  1. Jan 1970  apple-touch-icon-120x120.png
-r--r--r-- 5 root root 6.6K  1. Jan 1970  apple-touch-icon-152x152.png
-r--r--r-- 5 root root 8.1K  1. Jan 1970  apple-touch-icon-180x180.png
-r--r--r-- 5 root root 2.6K  1. Jan 1970  apple-touch-icon-60x60.png
-r--r--r-- 5 root root 3.2K  1. Jan 1970  apple-touch-icon-76x76.png
-r--r--r-- 5 root root 8.1K  1. Jan 1970  apple-touch-icon.png
-r--r--r-- 2 root root  374  1. Jan 1970  asset-manifest.json
-r--r--r-- 6 root root  246  1. Jan 1970  browserconfig.xml
-r--r--r-- 5 root root 1002  1. Jan 1970  favicon-16x16.png
-r--r--r-- 5 root root 1.8K  1. Jan 1970  favicon-32x32.png
-r--r--r-- 6 root root  15K  1. Jan 1970  favicon.ico
-r--r--r-- 2 root root 1.4K  1. Jan 1970  index.html
-r--r--r-- 5 root root 8.9K  1. Jan 1970  internet-radio-icon.svg
-r--r--r-- 6 root root  497  1. Jan 1970  manifest.webmanifest
-r--r--r-- 5 root root 6.9K  1. Jan 1970  mstile-144x144.png
-r--r--r-- 5 root root 7.2K  1. Jan 1970  mstile-150x150.png
-r--r--r-- 5 root root 8.1K  1. Jan 1970  mstile-310x150.png
-r--r--r-- 5 root root  17K  1. Jan 1970  mstile-310x310.png
-r--r--r-- 5 root root 4.8K  1. Jan 1970  mstile-70x70.png
-r--r--r-- 6 root root 1.5K  1. Jan 1970  navidrome-service-worker.js
-r--r--r-- 6 root root  329  1. Jan 1970  offline.html
-r--r--r-- 8 root root   67  1. Jan 1970  robots.txt
-r--r--r-- 6 root root 3.7K  1. Jan 1970  safari-pinned-tab.svg
