From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pantheon, nixos/cinnamon: Drop qgnomeplatform
Date: Thu, 17 Aug 2023 03:41:53 +0000
Message-ID: <248544.rc1296642650@nixpkgs.nixlore.dev>
In-Reply-To: <248544.rc1291419208@nixpkgs.nixlore.dev>
References: <248544@nixpkgs.nixlore.dev> <248544.rc1291419208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248544#discussion_r1296642650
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

> maybe disable if other desktop environments are enabled

Not sure if I get your idea right, I think both gtk2 and fusion are used in at least one desktops right now I think (e.g. budgie for gtk2 and xfce for fusion).
