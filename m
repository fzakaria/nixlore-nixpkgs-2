From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sddm: use attrs instead of plain text
Date: Sun, 27 Dec 2020 22:27:22 +0000
Message-ID: <107724.rc549171519@nixpkgs.nixlore.dev>
In-Reply-To: <107724.rc549150090@nixpkgs.nixlore.dev>
References: <107724@nixpkgs.nixlore.dev> <107724.rc549150090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107724#discussion_r549171519
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/sddm.nix b/nixos/modules/services/x11/display-managers/sddm.nix
> @@ -110,22 +108,22 @@ in
> [...]
>          '';
>        };
> 
> -      extraConfig = mkOption {
> -        type = types.lines;
> -        default = "";
> +      settings = mkOption {
> +        type = types.attrs;

Nice, thanks, fixed.
