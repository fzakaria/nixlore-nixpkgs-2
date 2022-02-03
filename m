From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] levuaska-gtk-theme: init at 1.0
Date: Thu, 03 Feb 2022 07:45:46 +0000
Message-ID: <157654.rc798293870@nixpkgs.nixlore.dev>
In-Reply-To: <157654.rc797581103@nixpkgs.nixlore.dev>
References: <157654@nixpkgs.nixlore.dev> <157654.rc797581103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157654#discussion_r798293870
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/levuaska-gtk-theme/default.nix b/pkgs/data/themes/levuaska-gtk-theme/default.nix
> @@ -0,0 +1,31 @@
> +{ lib, stdenv, fetchFromGitHub, autoreconfHook, gtk_engines }:
> +
> +stdenv.mkDerivation {
> +  version = "2021-1-31";
> +  pname = "levuaska-gtk-theme";
> +
> +  src = fetchFromGitHub {
> +    owner = "selene57";

Oh, okay. I seem to have misspelled your name when looking for your fork.
