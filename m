From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epkowa: add epson perfection v600 photo
Date: Fri, 19 Mar 2021 23:19:32 +0000
Message-ID: <116812.c803186666@nixpkgs.nixlore.dev>
In-Reply-To: <116812@nixpkgs.nixlore.dev>
References: <116812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116812#issuecomment-803186666
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 116812` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- epkowa

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

epkowa:

warning: build-tools-in-build-inputs
libtool is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/misc/drivers/epkowa/default.nix:328:3:
```
    |
328 |   buildInputs = [
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
warning: build-tools-in-build-inputs
makeWrapper is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/misc/drivers/epkowa/default.nix:328:3:
```
    |
328 |   buildInputs = [
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
warning: unused-argument
Unused argument: `patchelf`.
Near pkgs/misc/drivers/epkowa/default.nix:16:3:
```
   |
16 | , patchelf
   |   ^
```
