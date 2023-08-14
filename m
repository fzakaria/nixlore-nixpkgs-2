From: "Alper-Celik" <Alper-Celik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-desktop: add missing gsettings schemas on kaccess
Date: Mon, 14 Aug 2023 13:12:53 +0000
Message-ID: <243088.rc1293441488@nixpkgs.nixlore.dev>
In-Reply-To: <243088.rc1293438172@nixpkgs.nixlore.dev>
References: <243088@nixpkgs.nixlore.dev> <243088.rc1293438172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243088#discussion_r1293441488
X-GitHub-Login: Alper-Celik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/plasma-desktop/default.nix b/pkgs/desktops/plasma-5/plasma-desktop/default.nix
> @@ -58,7 +58,14 @@
>  , runCommandLocal
>  , makeWrapper
>  }:
> -
> +let
> +  # run gsettings with desktop schemas for using in "kcm_accces" kcm

thanks for pointing out 
forced pushed now
