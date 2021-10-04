From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.unite: remove manually packaging and use extension override
Date: Mon, 04 Oct 2021 12:49:06 +0000
Message-ID: <140298.rc721331343@nixpkgs.nixlore.dev>
In-Reply-To: <140298.rc720823416@nixpkgs.nixlore.dev>
References: <140298@nixpkgs.nixlore.dev> <140298.rc720823416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140298#discussion_r721331343
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/extensionOverrides.nix b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
> @@ -2,6 +2,7 @@
>    lib,
>    ddcutil,
>    gjs,
> +  xprop,
>  }:

In order to remain constructive:

@SuperSandro2000, please stop changing other people's formatting – anywhere nixpkgs – until the formatting question is resolved and automatically enforced. Diluting your reviews with format nitpicks does us all a disservice and wastes more time than it is useful. Having a consistent code style across the project is something worth striving for, but not at this price. If you are about this a lot, your energy would be better spent moving the relevant tooling and RFCs forward.
