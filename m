From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.httpcore: 0.12.0 -> 0.12.3
Date: Sat, 30 Jan 2021 22:56:59 +0000
Message-ID: <111348.c770293319@nixpkgs.nixlore.dev>
In-Reply-To: <111348@nixpkgs.nixlore.dev>
References: <111348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111348#issuecomment-770293319
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin evaluation failure:

```
error: while evaluating the attribute 'coq' at nixpkgs/pkgs/top-level/coq-packages.nix:124:3:
while evaluating 'recurseIntoAttrs' at nixpkgs/lib/attrsets.nix:502:5, called from nixpkgs/pkgs/top-level/coq-packages.nix:121:17:
while evaluating 'mapDerivationAttrset' at nixpkgs/lib/meta.nix:46:29, called from nixpkgs/pkgs/top-level/coq-packages.nix:121:35:
while evaluating 'mkCoqPackages' at nixpkgs/pkgs/top-level/coq-packages.nix:98:19, called from nixpkgs/pkgs/top-level/coq-packages.nix:118:22:
while evaluating 'filterPackages' at nixpkgs/pkgs/top-level/coq-packages.nix:72:24, called from nixpkgs/pkgs/top-level/coq-packages.nix:100:5:
while evaluating 'filterCoqPackages' at nixpkgs/pkgs/top-level/coq-packages.nix:75:23, called from nixpkgs/pkgs/top-level/coq-packages.nix:72:55:
while evaluating anonymous function at nixpkgs/pkgs/top-level/coq-packages.nix:77:22, called from nixpkgs/pkgs/top-level/coq-packages.nix:77:7:
while evaluating 'optional' at nixpkgs/lib/lists.nix:254:20, called from nixpkgs/pkgs/top-level/coq-packages.nix:78:11:
while evaluating the attribute 'meta.coqFilter' at nixpkgs/pkgs/stdenv/generic/make-derivation.nix:372:19:
while evaluating the attribute 'meta' at nixpkgs/pkgs/build-support/coq/default.nix:68:3:
while evaluating 'optionalAttrs' at nixpkgs/lib/attrsets.nix:349:25, called from nixpkgs/pkgs/build-support/coq/default.nix:73:5:
while evaluating anonymous function at nixpkgs/pkgs/build-support/coq/meta-fetch/default.nix:36:1, called from nixpkgs/pkgs/build-support/coq/default.nix:42:13:
while evaluating 'switch' at nixpkgs/pkgs/build-support/coq/extra-lib.nix:139:26, called from nixpkgs/pkgs/build-support/coq/meta-fetch/default.nix:37:1:
while evaluating 'switch-if' at nixpkgs/pkgs/build-support/coq/extra-lib.nix:111:18, called from nixpkgs/pkgs/build-support/coq/extra-lib.nix:144:5:
while evaluating 'findFirst' at nixpkgs/lib/lists.nix:199:5, called from nixpkgs/pkgs/build-support/coq/extra-lib.nix:111:22:
while evaluating 'combine' at nixpkgs/pkgs/build-support/coq/extra-lib.nix:141:21, called from nixpkgs/pkgs/build-support/coq/extra-lib.nix:144:34:
while evaluating 'opTruncate' at nixpkgs/pkgs/build-support/coq/extra-lib.nix:7:28, called from nixpkgs/pkgs/development/coq-modules/Cheerios/default.nix:7:23:
while evaluating 'versionAtLeast' at nixpkgs/lib/strings.nix:503:24, called from nixpkgs/pkgs/build-support/coq/extra-lib.nix:8:10:
while evaluating 'versionOlder' at nixpkgs/lib/strings.nix:491:22, called from nixpkgs/lib/strings.nix:503:29:
while evaluating 'truncate' at nixpkgs/pkgs/build-support/coq/extra-lib.nix:6:21, called from nixpkgs/pkgs/build-support/coq/extra-lib.nix:8:14:
while evaluating 'sublist' at nixpkgs/lib/lists.nix:589:5, called from nixpkgs/pkgs/build-support/coq/extra-lib.nix:6:46:
while evaluating the attribute 'coq-version' at nixpkgs/pkgs/applications/science/logic/coq/default.nix:75:12:
while evaluating anonymous function at nixpkgs/pkgs/build-support/coq/meta-fetch/default.nix:36:1, called from nixpkgs/pkgs/applications/science/logic/coq/default.nix:47:13:
while evaluating 'switch' at nixpkgs/pkgs/build-support/coq/extra-lib.nix:139:26, called from nixpkgs/pkgs/build-support/coq/meta-fetch/default.nix:37:1:
while evaluating 'switch-if' at nixpkgs/pkgs/build-support/coq/extra-lib.nix:111:18, called from nixpkgs/pkgs/build-support/coq/extra-lib.nix:144:5:
while evaluating 'findFirst' at nixpkgs/lib/lists.nix:199:5, called from nixpkgs/pkgs/build-support/coq/extra-lib.nix:111:22:
while evaluating 'combine' at nixpkgs/pkgs/build-support/coq/extra-lib.nix:141:21, called from nixpkgs/pkgs/build-support/coq/extra-lib.nix:144:34:
undefined variable 'isPath' at nixpkgs/pkgs/build-support/coq/meta-fetch/default.nix:63:12
```
