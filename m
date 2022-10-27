From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] licenses: remove fdl aliases
Date: Thu, 27 Oct 2022 20:49:00 +0000
Message-ID: <196007.rc1007361302@nixpkgs.nixlore.dev>
In-Reply-To: <196007.rc1005507585@nixpkgs.nixlore.dev>
References: <196007@nixpkgs.nixlore.dev> <196007.rc1005507585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196007#discussion_r1007361302
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/devtools/gnome-devel-docs/default.nix b/pkgs/desktops/gnome/devtools/gnome-devel-docs/default.nix
> @@ -17,10 +17,10 @@ stdenv.mkDerivation rec {
> [...]
>  
>    meta = with lib; {
> -    homepage = "https://github.com/GNOME/gnome-devel-docs";
> +    homepage = "https://gitlab.gnome.org/Archive/gnome-devel-docs";
>      description = "Developer documentation for GNOME";
>      maintainers = teams.gnome.members;
> -    license = licenses.fdl12;
> +    license = licenses.fdl11Plus;

Rebased.
