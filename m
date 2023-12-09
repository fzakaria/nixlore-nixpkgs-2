From: "9ary" <9ary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pico-sdk: Make full SDK available
Date: Sat, 09 Dec 2023 18:14:05 +0000
Message-ID: <260566.rc1421501428@nixpkgs.nixlore.dev>
In-Reply-To: <260566.patch.1030856f6633@nixpkgs.nixlore.dev>
References: <260566@nixpkgs.nixlore.dev> <260566.patch.1030856f6633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260566#discussion_r1421501428
X-GitHub-Login: 9ary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/picotool/default.nix b/pkgs/development/tools/picotool/default.nix
> @@ -1,4 +1,4 @@
> -{ lib, stdenv, fetchFromGitHub, cmake, pkg-config, libusb1, pico-sdk }:
> +{ lib, stdenv, fetchFromGitHub, cmake, pkg-config, libusb1, pico-sdk-minimal }:

You should override this in the top-level instead.
