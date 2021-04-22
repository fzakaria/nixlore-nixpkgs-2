From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Riscv gcc refuses to evaluate for riscv64-embedded
Date: Thu, 22 Apr 2021 16:43:21 +0000
Message-ID: <120240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120240
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I try to evaluate `pkgs.pkgsCross.riscv64-embedded.gcc`, I get the following error:
```
error: Package ‘gcc-debug-wrapper-10.2.0’ in /nix/store/dq8r0icaprzfb9b1afpggliaa9h8ivsl-source/pkgs/build-support/cc-wrapper/default.nix:506 is not supported on ‘riscv64-none’, refusing to evaluate.

       a) To temporarily allow packages that are unsupported for this system, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowUnsupportedSystem = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowUnsupportedSystem = true; }
       to ~/.config/nixpkgs/config.nix.
```
       
How hard would it be to add in riscv support for gcc? Could someone direct me towards a starting point to do this?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/120240
