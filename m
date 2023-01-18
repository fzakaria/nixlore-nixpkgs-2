From: "CorbanR" <CorbanR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vagrant fails to build on NixOS x86_64
Date: Wed, 18 Jan 2023 18:05:50 +0000
Message-ID: <211153.c1387494380@nixpkgs.nixlore.dev>
In-Reply-To: <211153@nixpkgs.nixlore.dev>
References: <211153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211153#issuecomment-1387494380
X-GitHub-Login: CorbanR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am also experiencing the same issue on current master

`nix-shell -p nix-info --run "nix-info -m"`

```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.6.0, macOS 12.6.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.12.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/qvkzwk5awk8np49w7yd8alisl316l2dr-source`
```
