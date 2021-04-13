From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exa: 0.10.0 -> 0.10.1
Date: Tue, 13 Apr 2021 02:23:31 +0000
Message-ID: <119274.c818383299@nixpkgs.nixlore.dev>
In-Reply-To: <119274@nixpkgs.nixlore.dev>
References: <119274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119274#issuecomment-818383299
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got a failure on darwin, here are the logs
```
error: builder for '/nix/store/8qskhbxm5748j4ldnalcyq8wq2ymksr9-exa-0.10.1.drv' failed with exit code 101;
       last 10 log lines:
       > patching sources
       > Executing cargoSetupPostPatchHook
       > Validating consistency between /private/tmp/nix-build-exa-0.10.1.drv-0/source//Cargo.lock and /private/tmp/nix-build-exa-0.10.1.drv-0/exa-0.10.1-vendor.tar.gz/Cargo.lock
       > Finished cargoSetupPostPatchHook
       > configuring
       > building
       > Executing cargoBuildHook
       > ++ env CC_x86_64-apple-darwin=/nix/store/2pb1r2zgw6yiabv4v3d4j66d3vwgdd5q-clang-wrapper-7.1.0/bin/cc CXX_x86_64-apple-darwin=/nix/store/2pb1r2zgw6yiabv4v3d4j66d3vwgdd5q-clang-wrapper-7.1.0/bin/c++ CC_x86_64-apple-darwin=/nix/store/2pb1r2zgw6yiabv4v3d4j66d3vwgdd5q-clang-wrapper-7.1.0/bin/cc CXX_x86_64-apple-darwin=/nix/store/2pb1r2zgw6yiabv4v3d4j66d3vwgdd5q-clang-wrapper-7.1.0/bin/c++ cargo build -j 4 --target x86_64-apple-darwin --frozen --release
       > error: the lock file /private/tmp/nix-build-exa-0.10.1.drv-0/source/Cargo.lock needs to be updated but --frozen was passed to prevent this
       > If you want to try to generate the lock file without accessing the network, use the --offline flag.
```

Not sure what the fix would be here.
