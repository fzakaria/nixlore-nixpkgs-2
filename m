From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden: 2023.9.0 -> 2023.9.3
Date: Sun, 22 Oct 2023 16:11:45 +0000
Message-ID: <260699.rc1367930732@nixpkgs.nixlore.dev>
In-Reply-To: <260699.patch.5dab9d0ffce4@nixpkgs.nixlore.dev>
References: <260699@nixpkgs.nixlore.dev> <260699.patch.5dab9d0ffce4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260699#discussion_r1367930732
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/bitwarden/default.nix b/pkgs/tools/security/bitwarden/default.nix
> @@ -26,7 +26,7 @@ let
>    icon = "bitwarden";
>  
>    buildNpmPackage' = buildNpmPackage.override { nodejs = nodejs_18; };
> -  electron = electron_24;
> +  electron = electron_25;
>  
>    desktopItem = makeDesktopItem {

Would be nice if we would use copyDekstopItems instead of manually copying it.
