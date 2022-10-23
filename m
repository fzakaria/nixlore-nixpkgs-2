From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add gnome theme for qt6
Date: Sun, 23 Oct 2022 10:07:51 +0000
Message-ID: <182580.rc1002682455@nixpkgs.nixlore.dev>
In-Reply-To: <182580.patch.a2e21c76c7d3@nixpkgs.nixlore.dev>
References: <182580@nixpkgs.nixlore.dev> <182580.patch.a2e21c76c7d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182580#discussion_r1002682455
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
> @@ -380,8 +380,8 @@ in
>          })
>        ];
>  
> -      # Harmonize Qt5 application style and also make them use the portal for file chooser dialog.
> -      qt5 = {
> +      # Harmonize QT application style and also make them use the portal for file chooser dialog.

Qt uses lowercase t in their name.
