From: "SoraTenshi" <SoraTenshi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tokyo-night-gtk: init at 2023.01.17
Date: Wed, 15 Feb 2023 01:15:42 +0000
Message-ID: <216098.rc1106549231@nixpkgs.nixlore.dev>
In-Reply-To: <216098.rc1105208022@nixpkgs.nixlore.dev>
References: <216098@nixpkgs.nixlore.dev> <216098.rc1105208022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216098#discussion_r1106549231
X-GitHub-Login: SoraTenshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/tokyo-night-gtk/default.nix b/pkgs/data/themes/tokyo-night-gtk/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  };
> +
> +  propagatedUserEnvPkgs = [
> +    gtk-engine-murrine
> +  ];
> +
> +  buildInputs = [
> +    gnome-themes-extra

> As this package is not actually built (just copying the files to output), I think removing buildInputs altogether is the right solution. Please try and test.

my reasoning behind it is, that the already [existing catpuccin-gtk-theme](https://github.com/NixOS/nixpkgs/blob/nixos-22.11/pkgs/data/themes/catppuccin-gtk/default.nix) should also be adjusted, unless it's different?
