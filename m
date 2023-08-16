From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pantheon, nixos/cinnamon: Drop qgnomeplatform
Date: Wed, 16 Aug 2023 14:09:38 +0000
Message-ID: <248544.rc1295977900@nixpkgs.nixlore.dev>
In-Reply-To: <248544.rc1291419208@nixpkgs.nixlore.dev>
References: <248544@nixpkgs.nixlore.dev> <248544.rc1291419208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248544#discussion_r1295977900
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/cinnamon.nix b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
> @@ -212,11 +212,6 @@ in
>        programs.bash.vteIntegration = mkDefault true;
>        programs.zsh.vteIntegration = mkDefault true;
>  
> -      # Harmonize Qt applications under Cinnamon
> -      qt.enable = true;
> -      qt.platformTheme = "gnome";
> -      qt.style = "adwaita";

> the matching theme feature sounds nice

Ugh, so to be clear shall we apply the gtk2 platformtheme & style by default or do you think asking users to do that in their NixOS config is okay? :joy: We actually should have fair reasons to do either
