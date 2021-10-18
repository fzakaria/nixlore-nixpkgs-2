From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update gnome extensions and remove manuall packaging for dash-to-dock
Date: Mon, 18 Oct 2021 09:22:44 +0000
Message-ID: <142037.rc730733064@nixpkgs.nixlore.dev>
In-Reply-To: <142037.rc730667517@nixpkgs.nixlore.dev>
References: <142037@nixpkgs.nixlore.dev> <142037.rc730667517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142037#discussion_r730733064
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/extensionOverrides.nix b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
> @@ -11,6 +11,10 @@
>  # the upstream repository's sources.
>  super: super // {
>  
> +  "dash-to-dock@micxgx.gmail.com" = super."unite@hardpixel.eu".overrideAttrs (old: {

🤦🏻‍♂️
