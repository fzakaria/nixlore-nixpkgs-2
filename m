From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang: fix crosscompilation for 16.x
Date: Mon, 19 Jun 2023 19:48:44 +0000
Message-ID: <238597.c1597679433@nixpkgs.nixlore.dev>
In-Reply-To: <238597@nixpkgs.nixlore.dev>
References: <238597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238597#issuecomment-1597679433
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm, that all rebuild successfully exactly on this commit:
```
 nix build ".#pkgsCross.aarch64-multiplatform.clang_16" -L --cores 24
 ```
