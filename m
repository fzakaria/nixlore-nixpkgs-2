From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geeqie: 1.5.1 -> 1.6
Date: Sun, 11 Jul 2021 17:29:46 +0000
Message-ID: <129897.rc667512322@nixpkgs.nixlore.dev>
In-Reply-To: <129897.patch.2652e7194512@nixpkgs.nixlore.dev>
References: <129897@nixpkgs.nixlore.dev> <129897.patch.2652e7194512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129897#discussion_r667512322
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/geeqie/default.nix b/pkgs/applications/graphics/geeqie/default.nix
> @@ -23,12 +39,23 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  nativeBuildInputs = [ pkg-config autoconf automake gettext intltool
> +  nativeBuildInputs = [
> +    pkg-config
> +    autoconf
> +    automake
> +    gettext
> +    intltool

This could be simplified with autoreconfHook.
