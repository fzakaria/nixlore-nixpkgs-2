From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/cinnamon: make it possible to remove core packages
Date: Wed, 09 Nov 2022 13:59:46 +0000
Message-ID: <200167.rc1017975873@nixpkgs.nixlore.dev>
In-Reply-To: <200167.patch.8380ac45386c@nixpkgs.nixlore.dev>
References: <200167@nixpkgs.nixlore.dev> <200167.patch.8380ac45386c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200167#discussion_r1017975873
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/cinnamon.nix b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
> @@ -139,24 +144,17 @@ in
> [...]
>  
> -        # session requirements
> -        cinnamon-screensaver
> -        # cinnamon-killer-daemon: provided by cinnamon-common
> -        networkmanagerapplet # session requirement - also nm-applet not needed
> -
>          # For a polkit authentication agent
>          polkit_gnome

removing this breaks privilege prompts
