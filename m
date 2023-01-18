From: "rei284" <rei284@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] catppuccin-papirus-folders: init at unstable-2022-12-04
Date: Wed, 18 Jan 2023 15:34:21 +0000
Message-ID: <207211.rc1073698154@nixpkgs.nixlore.dev>
In-Reply-To: <207211.rc1073697179@nixpkgs.nixlore.dev>
References: <207211@nixpkgs.nixlore.dev> <207211.rc1073697179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207211#discussion_r1073698154
X-GitHub-Login: rei284
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/catppuccin-papirus-folders/default.nix b/pkgs/data/icons/catppuccin-papirus-folders/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    '';
> +
> +    installPhase = ''
> +      runHook preInstall
> +      mkdir -p $out/share/icons
> +      cp -r --no-preserve=mode ${papirus-icon-theme}/share/icons/Papirus* $out/share/icons
> +      cp -r src/* $out/share/icons/Papirus
> +      cp -r src/* $out/share/icons/Papirus-Dark

ah okay
