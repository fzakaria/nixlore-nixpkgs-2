From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ecl, ecl_16_1_2: fix linking of natively built libraries and executables
Date: Sun, 08 Aug 2021 21:39:45 +0000
Message-ID: <133176.c894859236@nixpkgs.nixlore.dev>
In-Reply-To: <133176@nixpkgs.nixlore.dev>
References: <133176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133176#issuecomment-894859236
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133176` at ccef83bd run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages skipped due to time constraints:

- sage
- sageWithDoc

  4 packages built successfully:

- ecl
- ecl_16_1_2
- eql
- maxima-ecl

  11 suggestions:

- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/compilers/ecl/default.nix:31:14:
```
   |
31 |   inherit (s) name version;
   |              ^
```
Near pkgs/development/compilers/ecl/default.nix:31:14:
```
   |
31 |   inherit (s) name version;
   |              ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

autoconf is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/compilers/ecl/16.1.2.nix:33:10:
```
   |
33 |   inherit buildInputs propagatedBuildInputs;
   |          ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

makeWrapper is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/compilers/ecl/16.1.2.nix:33:10:
```
   |
33 |   inherit buildInputs propagatedBuildInputs;
   |          ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

makeWrapper is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/compilers/ecl/default.nix:32:10:
```
   |
32 |   inherit buildInputs propagatedBuildInputs;
   |          ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

automake is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/compilers/ecl/16.1.2.nix:33:10:
```
   |
33 |   inherit buildInputs propagatedBuildInputs;
   |          ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/compilers/ecl/16.1.2.nix:66:5:
```
   |
66 |     ./ecl-1.16.2-libffi-3.3-abi.patch
   |     ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

libtool is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/compilers/ecl/default.nix:32:10:
```
   |
32 |   inherit buildInputs propagatedBuildInputs;
   |          ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

libtool is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/compilers/ecl/16.1.2.nix:33:10:
```
   |
33 |   inherit buildInputs propagatedBuildInputs;
   |          ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/compilers/ecl/16.1.2.nix:32:14:
```
   |
32 |   inherit (s) name version;
   |              ^
```
Near pkgs/development/compilers/ecl/16.1.2.nix:32:14:
```
   |
32 |   inherit (s) name version;
   |              ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

automake is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/compilers/ecl/default.nix:32:10:
```
   |
32 |   inherit buildInputs propagatedBuildInputs;
   |          ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

autoconf is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/compilers/ecl/default.nix:32:10:
```
   |
32 |   inherit buildInputs propagatedBuildInputs;
   |          ^
```
--------

Result of `nixpkgs-review pr 133176` at 18a4e4f9 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- ecl
- ecl_16_1_2
- eql
- maxima-ecl
