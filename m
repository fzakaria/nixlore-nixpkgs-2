From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dwm: add package option
Date: Sun, 16 Oct 2022 18:09:29 +0000
Message-ID: <196301.rc996474822@nixpkgs.nixlore.dev>
In-Reply-To: <196301.patch.0d07870dc553@nixpkgs.nixlore.dev>
References: <196301@nixpkgs.nixlore.dev> <196301.patch.0d07870dc553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196301#discussion_r996474822
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/window-managers/dwm.nix b/nixos/modules/services/x11/window-managers/dwm.nix
> @@ -25,12 +45,12 @@ in
>        { name = "dwm";
>          start =
>            ''
> -            dwm &
> +            ${cfg.package}/bin/dwm &

If an user has installed dwm, then the users dwm should be started. So I would prefer to start dwm without absolute path.
