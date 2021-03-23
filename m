From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibm-sw-tpm2: 1637 -> 1661
Date: Tue, 23 Mar 2021 11:00:58 +0000
Message-ID: <117338.c804810884@nixpkgs.nixlore.dev>
In-Reply-To: <117338@nixpkgs.nixlore.dev>
References: <117338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117338#issuecomment-804810884
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117338` at e1e35e2f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- libsForQt512.discover
- libsForQt514.discover

  11 packages built successfully:

- fwupd
- gnome-firmware-updater
- gnome3.gnome-software
- ibm-sw-tpm2
- libsForQt5.discover (libsForQt515.discover ,plasma5Packages.discover)
- python38Packages.tpm2-pytss
- python39Packages.tpm2-pytss
- tpm2-abrmd
- tpm2-pkcs11
- tpm2-tools
- tpm2-tss

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/security/ibm-sw-tpm2/default.nix:27:3:
```
   |
27 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 117338` at e1e35e2f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- libsForQt512.discover
- libsForQt514.discover

  10 packages built successfully:

- fwupd
- gnome-firmware-updater
- ibm-sw-tpm2
- libsForQt5.discover (libsForQt515.discover ,plasma5Packages.discover)
- python38Packages.tpm2-pytss
- python39Packages.tpm2-pytss
- tpm2-abrmd
- tpm2-pkcs11
- tpm2-tools
- tpm2-tss

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/security/ibm-sw-tpm2/default.nix:27:3:
```
   |
27 |   installPhase = ''
   |   ^
```
