From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openrgb: 0.4 -> 0.5
Date: Mon, 07 Dec 2020 18:42:37 +0000
Message-ID: <106264.rc537739991@nixpkgs.nixlore.dev>
In-Reply-To: <106264.patch.ec9bdbccb96f@nixpkgs.nixlore.dev>
References: <106264@nixpkgs.nixlore.dev> <106264.patch.ec9bdbccb96f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106264#discussion_r537739991
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/openrgb/default.nix b/pkgs/applications/misc/openrgb/default.nix
> @@ -1,35 +1,25 @@
> -{ mkDerivation, lib, fetchFromGitHub, qmake, libusb1, hidapi, pkg-config, fetchpatch }:
> +{ stdenv, lib, fetchFromGitLab, qt5, libusb1, hidapi, pkg-config }:

please follow https://nixos.org/manual/nixpkgs/stable/#sec-language-qt
```suggestion
{ mkDerivation, lib, fetchFromGitLab, qmake, libusb1, hidapi, pkg-config }:
```
