From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] hydra-unstable: 2021-04-29 -> 2021-05-03
Date: Tue, 04 May 2021 20:04:37 +0000
Message-ID: <121731.c832208158@nixpkgs.nixlore.dev>
In-Reply-To: <121731@nixpkgs.nixlore.dev>
References: <121731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121731#issuecomment-832208158
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121731` at 451477e7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages built successfully:

- hydra-unstable
- perl530Packages.CryptArgon2
- perl530Packages.CryptPassphrase
- perl530Packages.CryptPassphraseArgon2
- perl530Packages.StringCompareConstantTime
- perl532Packages.CryptArgon2
- perl532Packages.CryptPassphrase
- perl532Packages.CryptPassphraseArgon2
- perl532Packages.StringCompareConstantTime

  8 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

autoconf is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/tools/misc/hydra/common.nix:84:3:
```
   |
84 |   buildInputs =
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

makeWrapper is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/tools/misc/hydra/common.nix:84:3:
```
   |
84 |   buildInputs =
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

unzip is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/tools/misc/hydra/common.nix:84:3:
```
   |
84 |   buildInputs =
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

automake is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/tools/misc/hydra/common.nix:84:3:
```
   |
84 |   buildInputs =
   |   ^
```
- warning: unused-argument

Unused argument: `darcs`.
Near pkgs/development/tools/misc/hydra/common.nix:3:23:
```
  |
3 | , top-git, mercurial, darcs, subversion, breezy, openssl, bzip2, libxslt
  |                       ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

libtool is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/tools/misc/hydra/common.nix:84:3:
```
   |
84 |   buildInputs =
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/tools/misc/hydra/common.nix:136:5:
```
    |
136 |     license = licenses.gpl3;
    |     ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

subversion is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/tools/misc/hydra/common.nix:84:3:
```
   |
84 |   buildInputs =
   |   ^
```
--------

Result of `nixpkgs-review pr 121731` at 451477e7 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages built successfully:

- hydra-unstable
- perl530Packages.CryptArgon2
- perl530Packages.CryptPassphrase
- perl530Packages.CryptPassphraseArgon2
- perl530Packages.StringCompareConstantTime
- perl532Packages.CryptArgon2
- perl532Packages.CryptPassphrase
- perl532Packages.CryptPassphraseArgon2
- perl532Packages.StringCompareConstantTime
