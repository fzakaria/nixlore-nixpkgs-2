From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-gtk: unstable-2022-02-24 -> unstable-2022-08-01
Date: Thu, 11 Aug 2022 07:08:30 +0000
Message-ID: <184860.rc943160251@nixpkgs.nixlore.dev>
In-Reply-To: <184860.rc943147750@nixpkgs.nixlore.dev>
References: <184860@nixpkgs.nixlore.dev> <184860.rc943147750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184860#discussion_r943160251
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/catppuccin-gtk/default.nix b/pkgs/data/themes/catppuccin-gtk/default.nix
> @@ -37,13 +37,13 @@ assert assertUnknown;
>  
>  stdenvNoCC.mkDerivation rec {
>    pname = "catppuccin-gtk";
> -  version = "unstable-2022-02-24";
> +  version = "0.2.5+date=2022-08-01";

I understand, I'll just revert the versioning to how it was.
