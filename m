From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/boot: fix intermittent biosUsb failure
Date: Sun, 08 May 2022 17:44:23 +0000
Message-ID: <172059.rc867522062@nixpkgs.nixlore.dev>
In-Reply-To: <172059.patch.893e88918222@nixpkgs.nixlore.dev>
References: <172059@nixpkgs.nixlore.dev> <172059.patch.893e88918222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172059#discussion_r867522062
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/seabios/default.nix b/pkgs/applications/virtualization/seabios/default.nix
> @@ -1,4 +1,11 @@
> -{ lib, stdenv, fetchgit, acpica-tools, python3 }:
> +{ lib, stdenv, fetchgit, acpica-tools, python3

(the changes to this file might still be kinda nice to have, but no big deal anymore I guess)
