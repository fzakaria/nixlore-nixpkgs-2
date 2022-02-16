From: "Unkn0wnCat" <Unkn0wnCat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plasma-theme-switcher: init at 0.1
Date: Wed, 16 Feb 2022 19:51:53 +0000
Message-ID: <160183.rc808399641@nixpkgs.nixlore.dev>
In-Reply-To: <160183.rc808144458@nixpkgs.nixlore.dev>
References: <160183@nixpkgs.nixlore.dev> <160183.rc808144458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160183#discussion_r808399641
X-GitHub-Login: Unkn0wnCat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/plasma-theme-switcher/default.nix b/pkgs/applications/misc/plasma-theme-switcher/default.nix
> @@ -0,0 +1,42 @@
> +{
> +  stdenv, lib, cmake, extra-cmake-modules, fetchFromGitHub, qtbase, kdeFrameworks
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "plasma-theme-switcher";
> +  version = "0.1";
> +  dontWrapQtApps = true;

It refuses to compile without that line.

`Error: wrapQtAppsHook is not used, and dontWrapQtApps is not set.` in the qtPreHook
