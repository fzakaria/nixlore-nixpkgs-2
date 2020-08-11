From: "rudolph9" <rudolph9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xmonad: Fix behavior of config opt
Date: Tue, 11 Aug 2020 02:12:06 +0000
Message-ID: <95122.rc468285800@nixpkgs.nixlore.dev>
In-Reply-To: <95122.rc468282031@nixpkgs.nixlore.dev>
References: <95122@nixpkgs.nixlore.dev> <95122.rc468282031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95122#discussion_r468285800
X-GitHub-Login: rudolph9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/window-managers/xmonad.nix b/nixos/modules/services/x11/window-managers/xmonad.nix
> @@ -83,7 +83,7 @@ in
>        session = [{
>          name = "xmonad";
>          start = if (cfg.config != null) then ''
> -          ${xmonadBin}

that seems reasonable.
