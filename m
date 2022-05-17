From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-gtk: init at unstable-2022-02-24
Date: Tue, 17 May 2022 17:00:12 +0000
Message-ID: <173050.rc875059715@nixpkgs.nixlore.dev>
In-Reply-To: <173050.rc873074923@nixpkgs.nixlore.dev>
References: <173050@nixpkgs.nixlore.dev> <173050.rc873074923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173050#discussion_r875059715
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/catppuccin-gtk/default.nix b/pkgs/data/themes/catppuccin-gtk/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +  preInstall = ''
> +    mkdir -p $out/share/themes
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    bash scripts/install.sh -d $out/share/themes -t ${color} \

Could we maybe patch that out for now instead?
