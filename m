From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] meta.updateWalker: remove because it is not used
Date: Sun, 30 Jan 2022 00:14:37 +0000
Message-ID: <151363.c1025013067@nixpkgs.nixlore.dev>
In-Reply-To: <151363@nixpkgs.nixlore.dev>
References: <151363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151363#issuecomment-1025013067
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to have missed a couple of files?
https://github.com/NixOS/nixpkgs/blob/bcd452a5544131d486eac0493002d2341b3af022/pkgs/development/tools/misc/luarocks/default.upstream#L1
https://github.com/NixOS/nixpkgs/blob/30d4848ffc1b6b1768d08d6e5061cab6bcfd7561/pkgs/servers/nosql/apache-jena/fuseki-binary.upstream#L1
___
This is still used in one place, I'd suggest moving into the the same directory. 
https://github.com/NixOS/nixpkgs/blob/bcd452a5544131d486eac0493002d2341b3af022/pkgs/build-support/upstream-updater/urls-from-page.sh#L1
https://github.com/NixOS/nixpkgs/blob/5a17134ebddcb43c90332187e63f2650f1c6a7f5/pkgs/development/lisp-modules/from-quicklisp/barebones-quicklisp-expression.sh#L54 
___

Can also remove these from `.editorconfig`:

https://github.com/NixOS/nixpkgs/blob/3540d008808ab520d432f93353e45992e83a0506/.editorconfig#L70-L72
