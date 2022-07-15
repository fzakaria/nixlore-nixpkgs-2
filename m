From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cimgui: init at 1.87
Date: Fri, 15 Jul 2022 16:05:47 +0000
Message-ID: <181578.rc922308548@nixpkgs.nixlore.dev>
In-Reply-To: <181578.patch.4bf540addac6@nixpkgs.nixlore.dev>
References: <181578@nixpkgs.nixlore.dev> <181578.patch.4bf540addac6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181578#discussion_r922308548
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/imgui/cimgui.nix b/pkgs/development/libraries/imgui/cimgui.nix
> @@ -0,0 +1,46 @@
> +{ stdenv, lib, callPackage, fetchFromGitHub, luajit }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "cimgui";
> +  version = "1.87";

The [newer](https://github.com/cimgui/cimgui/releases/tag/1.88) version is out.
