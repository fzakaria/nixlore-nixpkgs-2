From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add fcitx5
Date: Sun, 29 Nov 2020 11:09:02 +0000
Message-ID: <104658.rc532193575@nixpkgs.nixlore.dev>
In-Reply-To: <104658.patch.14227a94b2a4@nixpkgs.nixlore.dev>
References: <104658@nixpkgs.nixlore.dev> <104658.patch.14227a94b2a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104658#discussion_r532193575
X-GitHub-Login: Vonfry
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

In the original issue,
> Keep it for now but mark it as deprecated with a note about fcitx5? 

This can be done in `aliases.nix`, and remove fcitx in the future.
