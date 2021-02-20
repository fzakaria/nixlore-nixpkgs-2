From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mcstatus: init at 5.1.1
Date: Sat, 20 Feb 2021 03:18:59 +0000
Message-ID: <113692.c782548624@nixpkgs.nixlore.dev>
In-Reply-To: <113692@nixpkgs.nixlore.dev>
References: <113692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113692#issuecomment-782548624
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 113692` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

11 packages built:

- python37Packages.aioguardian
- python37Packages.asyncio-dgram
- python37Packages.mcstatus
- python37Packages.pywizlight
- python38Packages.aioguardian
- python38Packages.asyncio-dgram
- python38Packages.mcstatus
- python38Packages.pywizlight
- python39Packages.asyncio-dgram
- python39Packages.mcstatus
- python39Packages.pywizlight

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python37Packages.aioguardian:

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.7-asyncio-dgram-1.2.0

Near pkgs/development/python-modules/aioguardian/default.nix:40:3:
```
   |
40 |   checkInputs = [
   |   ^
```
Near pkgs/development/python-modules/aioguardian/default.nix:33:3:
```
   |
33 |   propagatedBuildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md
Unused argument: `cryptography`.
Near pkgs/development/python-modules/aioguardian/default.nix:7:3:
```
  |
7 | , cryptography
  |   ^
```
python38Packages.aioguardian:

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.8-asyncio-dgram-1.2.0

Near pkgs/development/python-modules/aioguardian/default.nix:40:3:
```
   |
40 |   checkInputs = [
   |   ^
```
Near pkgs/development/python-modules/aioguardian/default.nix:33:3:
```
   |
33 |   propagatedBuildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md
Unused argument: `cryptography`.
Near pkgs/development/python-modules/aioguardian/default.nix:7:3:
```
  |
7 | , cryptography
  |   ^
```
