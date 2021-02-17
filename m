From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zasm: 4.2.6 -> 4.4.7, fix darwin build and cross-compilation
Date: Wed, 17 Feb 2021 16:03:31 +0000
Message-ID: <113402.c780661535@nixpkgs.nixlore.dev>
In-Reply-To: <113402@nixpkgs.nixlore.dev>
References: <113402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113402#issuecomment-780661535
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @siraben Does this build for you still on MacOS? I tried to build this via nixpkgs-review on Darwin and it failed for me.
> 
> I think the change of sha256 fixed NixOS but broke MacOS?

You are right, the build fails for me now

```
➜  nixpkgs git:(zasm-xcompile) ✗ nix build .#zasm; tb
error: hash mismatch in fixed-output derivation '/nix/store/pnrhmr65hbrckdybzfay81cc2rf7whch-source.drv':
         specified: sha256-OfbehpAyS77GslUNVzp9ZbXYEjcMi06yO3VLK0xP/2Y=
            got:    sha256-XBf852JYplyw3QDyPKTFw+THaL8c7Cm5pFhTVbeh2FE=
error: 1 dependencies of derivation '/nix/store/yix1xyra1izkiz5jp4j78k87wrkamm9w-zasm-4.4.7.drv' failed to build
```
