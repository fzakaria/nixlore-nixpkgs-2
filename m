From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] xfce4-screensaver: init at 4.16.0
Date: Tue, 23 Nov 2021 03:40:25 +0000
Message-ID: <146665.rc754784804@nixpkgs.nixlore.dev>
In-Reply-To: <146665.rc753527136@nixpkgs.nixlore.dev>
References: <146665@nixpkgs.nixlore.dev> <146665.rc753527136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146665#discussion_r754784804
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/xfce.nix b/nixos/modules/services/x11/desktop-managers/xfce.nix
> @@ -168,5 +169,6 @@ in
>        xfce4-notifyd
>      ];
>  
> +    security.pam.services.xfce4-screensaver.unixAuth = true;

> but wanting to be able to unlock the screen with just a fingerprint

This is already possible by enabling the relevant pam option.

Anyway, thanks for packaging xfce4-screensaver!
