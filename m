From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] udevil: refactor and fix #35650
Date: Thu, 08 Jul 2021 10:24:36 +0000
Message-ID: <128841.rc666067443@nixpkgs.nixlore.dev>
In-Reply-To: <128841.patch.ec5c08171518@nixpkgs.nixlore.dev>
References: <128841@nixpkgs.nixlore.dev> <128841.patch.ec5c08171518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128841#discussion_r666067443
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/udevil/default.nix b/pkgs/applications/misc/udevil/default.nix
> @@ -19,11 +27,18 @@ stdenv.mkDerivation {
> [...]
> +
> +  meta = with lib; {
>      description = "A command line Linux program which mounts and unmounts removable devices without a password, shows device info, and monitors device changes";
>      homepage = "https://ignorantguru.github.io/udevil/";
> -    platforms = lib.platforms.linux;
> -    license = lib.licenses.gpl3;
> +    platforms = platforms.linux;
> +    license = licenses.gpl3;

Do you know if the license is gpl3Only or gpl3Plus?
