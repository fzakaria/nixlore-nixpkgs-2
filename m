From: "poscat0x04" <poscat0x04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add fcitx5
Date: Sun, 29 Nov 2020 12:16:59 +0000
Message-ID: <104658.rc532201452@nixpkgs.nixlore.dev>
In-Reply-To: <104658.rc532193575@nixpkgs.nixlore.dev>
References: <104658@nixpkgs.nixlore.dev> <104658.rc532193575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104658#discussion_r532201452
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/i18n/input-method/default.nix b/nixos/modules/i18n/input-method/default.nix
> @@ -29,7 +29,7 @@ in
>    options.i18n = {
>      inputMethod = {
>        enabled = mkOption {
> -        type    = types.nullOr (types.enum [ "ibus" "fcitx" "nabi" "uim" "hime" ]);
> +        type    = types.nullOr (types.enum [ "ibus" "fcitx" "fcitx5" "nabi" "uim" "hime" ]);

fcitx is still being maintained and people are still using it so I see no point in deprecating it.
