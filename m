From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: fix darwin build
Date: Fri, 21 May 2021 09:03:18 +0000
Message-ID: <123872.c845802738@nixpkgs.nixlore.dev>
In-Reply-To: <123872@nixpkgs.nixlore.dev>
References: <123872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123872#issuecomment-845802738
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a failure on my darwin system, maybe the failure is not related
```
nix log /nix/store/imzd5afyz6zysngvnkk81vq5hya9fxii-out-of-tree-1.4.0.drv

github.com/mattn/go-sqlite3
# github.com/mattn/go-sqlite3
In file included from _cgo_export.c:4:
callback.go:15:10: fatal error: 'sqlite3-binding.h' file not found
