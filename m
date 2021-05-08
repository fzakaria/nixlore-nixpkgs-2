From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xgboost: 0.90 -> 1.4.1
Date: Sat, 08 May 2021 21:27:57 +0000
Message-ID: <122234.c835522365@nixpkgs.nixlore.dev>
In-Reply-To: <122234@nixpkgs.nixlore.dev>
References: <122234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122234#issuecomment-835522365
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122234` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- python38Packages.dask-xgboost
- python38Packages.optuna
- python39Packages.dask-xgboost
- python39Packages.optuna

  1 package failed to build:

- haskellPackages.xgboost-haskell

  3 packages built:

- python38Packages.xgboost
- python39Packages.xgboost
- xgboost

------------------
```
error: builder for '/nix/store/z957s8dfkxp2pk7d9jcgls4wppqifdsf-xgboost-haskell-0.1.0.0.drv' failed with exit code 1;
       last 10 log lines:
       > impure path `/private/tmp/nix-build-xgboost-haskell-0.1.0.0.drv-0/ghc21628_0/ghc_26.filelist' used in link
       >
       > <no location info>: error:
       >     `ld' failed in phase `Merge objects'. (Exit code: 1)
       > [4 of 5] Compiling ML.DMLC.XGBoost.Rabit.FFI ( src/ML/DMLC/XGBoost/Rabit/FFI.hs, dist/build/ML/DMLC/XGBoost/Rabit/FFI.o, dist/build/ML/DMLC/XGBoost/Rabit/FFI.dyn_o )
       > impure path `/private/tmp/nix-build-xgboost-haskell-0.1.0.0.drv-0/ghc21628_0/ghc_18.filelist' used in link
       >
       > <no location info>: error:
       >     `ld' failed in phase `Merge objects'. (Exit code: 1)
       > 
       For full logs, run 'nix log /nix/store/z957s8dfkxp2pk7d9jcgls4wppqifdsf-xgboost-haskell-0.1.0.0.drv'.
```
