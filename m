From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Waybar: remove waybar-hyprland
Date: Mon, 21 Aug 2023 16:07:46 +0000
Message-ID: <250551.rc1300333775@nixpkgs.nixlore.dev>
In-Reply-To: <250551.rc1300240071@nixpkgs.nixlore.dev>
References: <250551@nixpkgs.nixlore.dev> <250551.rc1300240071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250551#discussion_r1300333775
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/waybar/default.nix b/pkgs/applications/misc/waybar/default.nix
> @@ -44,7 +44,7 @@
>  
>  , cavaSupport ? true
>  , evdevSupport ? true
> -, hyprlandSupport ? false
> +, hyprlandSupport ? true

But this argument influences nothing on the rest of expression.
