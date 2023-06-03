From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emscripten: 3.1.24 -> 3.1.39, binaryen: 112 -> 113
Date: Sat, 03 Jun 2023 13:27:00 +0000
Message-ID: <229718.c1574951156@nixpkgs.nixlore.dev>
In-Reply-To: <229718@nixpkgs.nixlore.dev>
References: <229718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229718#issuecomment-1574951156
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix build -f. emscripten.src
error: hash mismatch in fixed-output derivation '/nix/store/zxmw0d6bzsxlils72gsya9vqd25307s9-source.drv':
         specified: sha256-hgndNMx+hvXyLzn6ip8Fhs+LAw98P3cqL8dJ+92jJmU=
            got:    sha256-woSod6Zd5zCcI/L+fs0SOCl4EKQKCDVvtQpcBWxBdTY=
```
Also on Hydra:
https://hydra.nixos.org/build/222636706/nixlog/1/tail
