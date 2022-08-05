From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfp: 0.5.5 -> 1.0.0
Date: Fri, 05 Aug 2022 10:10:21 +0000
Message-ID: <184929.c1206280200@nixpkgs.nixlore.dev>
In-Reply-To: <184929@nixpkgs.nixlore.dev>
References: <184929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184929#issuecomment-1206280200
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@spease This looks wired. Package builds fine but it also contains nix/store paths
```
[...]
results/zfp/nix
results/zfp/nix/store
results/zfp/nix/store/gc4d3j6iblghwyxj115ccm2xg2xwwzr5-zfp-1.0.0
results/zfp/nix/store/gc4d3j6iblghwyxj115ccm2xg2xwwzr5-zfp-1.0.0/bin
results/zfp/nix/store/gc4d3j6iblghwyxj115ccm2xg2xwwzr5-zfp-1.0.0/bin/array
results/zfp/nix/store/gc4d3j6iblghwyxj115ccm2xg2xwwzr5-zfp-1.0.0/bin/diffusion
results/zfp/nix/store/gc4d3j6iblghwyxj115ccm2xg2xwwzr5-zfp-1.0.0/bin/diffusionC
results/zfp/nix/store/gc4d3j6iblghwyxj115ccm2xg2xwwzr5-zfp-1.0.0/bin/inplace
results/zfp/nix/store/gc4d3j6iblghwyxj115ccm2xg2xwwzr5-zfp-1.0.0/bin/iterator
results/zfp/nix/store/gc4d3j6iblghwyxj115ccm2xg2xwwzr5-zfp-1.0.0/bin/iteratorC
[…]
```
