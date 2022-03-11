From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mate: allow remove any added package
Date: Fri, 11 Mar 2022 13:27:29 +0000
Message-ID: <163622.rc824711352@nixpkgs.nixlore.dev>
In-Reply-To: <163622.rc824649555@nixpkgs.nixlore.dev>
References: <163622@nixpkgs.nixlore.dev> <163622.rc824649555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163622#discussion_r824711352
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/mate.nix b/nixos/modules/services/x11/desktop-managers/mate.nix
> @@ -87,7 +85,7 @@ in
>          pkgs.xdg-user-dirs # Update user dirs as described in https://freedesktop.org/wiki/Software/xdg-user-dirs/
>          pkgs.mate.mate-settings-daemon
>          pkgs.yelp # for 'Contents' in 'Help' menus
> -      ];
> +      ]) config.environment.mate.excludePackages;

Done
