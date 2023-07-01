From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mouse-m908: init at 3.3
Date: Sat, 01 Jul 2023 14:34:39 +0000
Message-ID: <197661.rc1248861943@nixpkgs.nixlore.dev>
In-Reply-To: <197661.patch.1c0c971b25ea@nixpkgs.nixlore.dev>
References: <197661@nixpkgs.nixlore.dev> <197661.patch.1c0c971b25ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197661#discussion_r1248861943
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mouse-m908/default.nix b/pkgs/tools/misc/mouse-m908/default.nix
> @@ -0,0 +1,25 @@
> +{ lib, stdenv, fetchFromGitHub, libusb1, cmake, udev, pkg-config }:
> +
> +stdenv.mkDerivation rec {

you should do and remove the `rec` keyword here.
People prefer to use final attrs.
for more information see: 
    History: https://discourse.nixos.org/t/avoid-rec-expresions-in-nixpkgs/8293
    Documentation: https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes
    Recent example of implementation: https://github.com/NixOS/nixpkgs/compare/17f96f7b978e61576cfe16136eb418f74fab9952..9e6ea843e473d34d4f379b8b0d8ef0425a06defe

Feel free to ask questions.
