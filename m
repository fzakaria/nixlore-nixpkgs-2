From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome2: do not add alias by default
Date: Fri, 01 Apr 2022 10:47:45 +0000
Message-ID: <166790.rc840465475@nixpkgs.nixlore.dev>
In-Reply-To: <166790.rc840411595@nixpkgs.nixlore.dev>
References: <166790@nixpkgs.nixlore.dev> <166790.rc840411595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166790#discussion_r840465475
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-2/default.nix b/pkgs/desktops/gnome-2/default.nix
> @@ -62,7 +62,7 @@ lib.makeScope pkgs.newScope (self: with self; {
>      autoreconfHook = pkgs.autoreconfHook269;
>    };
>  
> -} // lib.optionalAttrs (config.allowAliases or true) {
> +} // lib.optionalAttrs (config.allowAliases or false) {

nice, thanks. i'll close this pr
