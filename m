From: "xavierzwirtz" <xavierzwirtz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cimgui: init at 1.87
Date: Sun, 17 Jul 2022 01:34:22 +0000
Message-ID: <181578.rc922756951@nixpkgs.nixlore.dev>
In-Reply-To: <181578.rc922308548@nixpkgs.nixlore.dev>
References: <181578@nixpkgs.nixlore.dev> <181578.rc922308548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181578#discussion_r922756951
X-GitHub-Login: xavierzwirtz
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

I switched this to use `imgui.version` so that the two packages move in lockstep.
