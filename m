From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome: rename from gnome3
Date: Fri, 07 May 2021 21:23:25 +0000
Message-ID: <122107.rc628537673@nixpkgs.nixlore.dev>
In-Reply-To: <122107.patch.cabf8b054974@nixpkgs.nixlore.dev>
References: <122107@nixpkgs.nixlore.dev> <122107.patch.cabf8b054974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122107#discussion_r628537673
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
> @@ -67,9 +67,69 @@ in
> [...]
> +      [ "services" "xserver" "desktopManager" "gnome" "extraGSettingsOverridePackages" ]
> +    )
> +    (mkRenamedOptionModule
> +      [ "services" "xserver" "desktopManager" "gnome3" "debug" ]
> +      [ "services" "xserver" "desktopManager" "gnome" "debug" ]
> +    )
> +    (mkRenamedOptionModule
> +      [ "services" "xserver" "desktopManager" "gnome3" "flashback" ]

Renaming a submodule probably will not work. Any ideas for a better solution?
