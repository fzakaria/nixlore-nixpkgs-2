From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elastix: 5.0.1 -> 5.1.0
Date: Fri, 27 Jan 2023 00:25:08 +0000
Message-ID: <210392.rc1088471036@nixpkgs.nixlore.dev>
In-Reply-To: <210392.rc1088469833@nixpkgs.nixlore.dev>
References: <210392@nixpkgs.nixlore.dev> <210392.rc1088469833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210392#discussion_r1088471036
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/biology/elastix/default.nix b/pkgs/development/libraries/science/biology/elastix/default.nix
> @@ -1,26 +1,18 @@
> -{ lib, stdenv, fetchFromGitHub, fetchpatch, cmake, itk_5_2, python3, Cocoa }:
> +{ lib, stdenv, fetchFromGitHub, fetchpatch, cmake, itk, Cocoa }:

Fixed, thanks.
