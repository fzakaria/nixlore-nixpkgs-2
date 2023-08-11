From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pantheon, nixos/cinnamon: Drop qgnomeplatform
Date: Fri, 11 Aug 2023 19:30:33 +0000
Message-ID: <248544.rc1291710142@nixpkgs.nixlore.dev>
In-Reply-To: <248544.rc1291419208@nixpkgs.nixlore.dev>
References: <248544@nixpkgs.nixlore.dev> <248544.rc1291419208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248544#discussion_r1291710142
X-GitHub-Login: mkg20001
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

fusion is a gtk3 theme? or both and gtk2 is just a name? i would prefer a gtk3 theme, because its newer
