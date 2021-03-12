From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-c-cal, aws-c-io: fix on big sur
Date: Fri, 12 Mar 2021 04:12:28 +0000
Message-ID: <116022.c797222015@nixpkgs.nixlore.dev>
In-Reply-To: <116022@nixpkgs.nixlore.dev>
References: <116022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116022#issuecomment-797222015
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116022` at d7e273cc run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- nix-exec

  54 packages skipped due to time constraints:

- aws-sdk-cpp
- bundix
- cabal2nix
- cachix
- common-updater-scripts
- crate2nix
- crystal2nix
- dep2nix
- fusionInventory
- go2nix
- ...

  3 packages built successfully:

- aws-c-cal <https://gist.github.com/d84f5e9182408116ca1b42edb64d3ea4>
- aws-c-event-stream <https://gist.github.com/edc4807af704d01c2fe8e6c2cbd32ec6>
- aws-c-io <https://gist.github.com/13c04b1ee8a2e6c5f60b5e2b110b0fe2>

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/libraries/aws-c-cal/default.nix:15:5:
```
   |
15 |     (fetchpatch {
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/libraries/aws-c-io/default.nix:15:5:
```
   |
15 |     (fetchpatch {
   |     ^
```
--------

Result of `nixpkgs-review pr 116022` at d7e273cc run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- hydra-unstable
- nix-direnv
- nix-exec
- nix-update
- nixFlakes
- nixUnstable
- nixpkgs-review
- nixui

  42 packages skipped due to time constraints:

- aws-sdk-cpp
- bundix
- cabal2nix
- cachix
- crate2nix
- dep2nix
- fusionInventory
- go2nix
- haskellPackages.cachix
- haskellPackages.hercules-ci-agent
- ...

  3 packages built successfully:

- aws-c-cal <https://gist.github.com/c222ce80c5a5af67f4875db44960f5cf>
- aws-c-event-stream <https://gist.github.com/c869fd78f889489e8f3e43f8cc9267b0>
- aws-c-io <https://gist.github.com/a617d70d6ed0c07966256dcee37d4c92>

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/libraries/aws-c-cal/default.nix:15:5:
```
   |
15 |     (fetchpatch {
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/libraries/aws-c-io/default.nix:15:5:
```
   |
15 |     (fetchpatch {
   |     ^
```
