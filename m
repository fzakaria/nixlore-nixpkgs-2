From: "goldyard" <goldyard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim compiles against Lua 5.1 instead of luajit on aarch64-darwin
Date: Mon, 25 Jul 2022 12:41:12 +0000
Message-ID: <128959.c1193998589@nixpkgs.nixlore.dev>
In-Reply-To: <128959@nixpkgs.nixlore.dev>
References: <128959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128959#issuecomment-1193998589
X-GitHub-Login: goldyard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This problem appear again, I used on ubuntu22.04 aarch64 (m1 Docker), and got same error with the NVIM 0.7.2:

```
NVIM v0.7.2
Build type: Release
Lua 5.1
Compiled by team+vim@tracker.debian.org

Features: +acl +iconv +tui
See ":help feature-compile"

   system vimrc file: "$VIM/sysinit.vim"
  fall-back for $VIM: "/usr/share/nvim"

Run :checkhealth for more info
```
And my luaSnip plugin can not work. (It's ok under intel x64)
