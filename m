From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.tpm2-pytss: init at 0.2.4
Date: Tue, 23 Feb 2021 08:34:09 +0000
Message-ID: <114080.c784004546@nixpkgs.nixlore.dev>
In-Reply-To: <114080@nixpkgs.nixlore.dev>
References: <114080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114080#issuecomment-784004546
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114080` at 2ddbb40d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- libsForQt512.discover
- libsForQt514.discover

  10 packages built:

- fwupd <https://gist.github.com/bf37ffa303a7813894fd9dbc3a898b8d>
- gnome-firmware-updater <https://gist.github.com/33f21abde1ddd223b024099110295884>
- libsForQt5.discover <https://gist.github.com/15059f87fe5b52db76493d9b0df00f9e> (libsForQt515.discover ,plasma5Packages.discover)
- python37Packages.tpm2-pytss <https://gist.github.com/0ab57b78f3cbc61cb6357717578b66fe>
- python38Packages.tpm2-pytss <https://gist.github.com/5c71b22171f6cae4951b45ec388b018b>
- python39Packages.tpm2-pytss <https://gist.github.com/7a18ffdabc4e5d1e10a74d839d4e65e0>
- tpm2-abrmd <https://gist.github.com/21d63f382458d2c83d83a9ed50b5f506>
- tpm2-pkcs11 <https://gist.github.com/22724e328457fa85c527c9e44c7fb740>
- tpm2-tools <https://gist.github.com/9d48f945fe85439cce88c61feef47444>
- tpm2-tss <https://gist.github.com/db045b57e9d86523130e0a0a37777389>

  1 suggestion:

- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/development/python-modules/tpm2-pytss/default.nix:1:8:
```
  |
1 | { lib, stdenv, buildPythonPackage, fetchPypi, pythonOlder
  |        ^
```
--------

Result of `nixpkgs-review pr 114080` at 2ddbb40d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- libsForQt512.discover
- libsForQt514.discover

  11 packages built:

- fwupd <https://gist.github.com/d60d3b1664e24615c75141a1ae1fbfba>
- gnome-firmware-updater <https://gist.github.com/bb802724785703f2c3af6ac2c10fb159>
- gnome3.gnome-software <https://gist.github.com/110291dccb2a9a8da764f79e3612d3a6>
- libsForQt5.discover <https://gist.github.com/03c9396c622211ff59adf9bf4abdbe4d> (libsForQt515.discover ,plasma5Packages.discover)
- python37Packages.tpm2-pytss <https://gist.github.com/8c102428a0ad18af0e282b894425b3d3>
- python38Packages.tpm2-pytss <https://gist.github.com/c73f6509d6c7332df26a0db5d5c45977>
- python39Packages.tpm2-pytss <https://gist.github.com/55ed55af47fe83ec121b49d6ea34e3af>
- tpm2-abrmd <https://gist.github.com/44e95430afc57d40ba3fd3f1f23e4fcc>
- tpm2-pkcs11 <https://gist.github.com/7d74c3e5c626541d82680ca2966be2cf>
- tpm2-tools <https://gist.github.com/0533cbc5d730e924bc1fe323818ff540>
- tpm2-tss <https://gist.github.com/3b59b71f972ade3176324cdb0493df48>

  1 suggestion:

- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/development/python-modules/tpm2-pytss/default.nix:1:8:
```
  |
1 | { lib, stdenv, buildPythonPackage, fetchPypi, pythonOlder
  |        ^
```
