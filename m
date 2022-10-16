From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dwm: add package option
Date: Sun, 16 Oct 2022 18:14:41 +0000
Message-ID: <196301.rc996475389@nixpkgs.nixlore.dev>
In-Reply-To: <196301.rc996474822@nixpkgs.nixlore.dev>
References: <196301@nixpkgs.nixlore.dev> <196301.rc996474822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196301#discussion_r996475389
X-GitHub-Login: bobvanderlinden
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

Isn't that against what other NixOS services and window managers do?

I'm fine making the change for backwards compatibility though. It just seems non-standard.
