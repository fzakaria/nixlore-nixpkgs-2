From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: luarocks test -- packaging issue
Date: Mon, 01 May 2023 13:42:44 +0000
Message-ID: <229291.c1529721668@nixpkgs.nixlore.dev>
In-Reply-To: <229291@nixpkgs.nixlore.dev>
References: <229291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229291#issuecomment-1529721668
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I pass `RT_DIR` as an argument, it works, but I still get the second "LuaRocks 3.9.1 bug" error (which might be an upstream issue)

```
luarocks test --tree /tmp/testdir RT_DIR=/nix/store/0z5kcds7b6qmm373s3b5w9ykvqbgw87i-glibc-2.37-8
```
