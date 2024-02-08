From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/system/boot/bootloaders: init
Date: Thu, 08 Feb 2024 17:42:09 +0000
Message-ID: <244907.rc1483362263@nixpkgs.nixlore.dev>
In-Reply-To: <244907.patch.e03a2aa569e5@nixpkgs.nixlore.dev>
References: <244907@nixpkgs.nixlore.dev> <244907.patch.e03a2aa569e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244907#discussion_r1483362263
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-bootloader-options.nix b/nixos/lib/make-bootloader-options.nix
> @@ -0,0 +1,35 @@
> +{ lib }:
> +/* Build a bootloader set of options */
> +let
> +  inherit (lib) mkOption types mdDoc;
> +
> +  commonOptions = {
> +      id = mkOption {

Indentation is weird. Please run `nixpkgs-fmt` or the tool in the recent formatting RFC.
