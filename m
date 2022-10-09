From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weechat: 3.6 -> 3.7 and other stuff
Date: Sun, 09 Oct 2022 16:24:53 +0000
Message-ID: <195239.rc990809135@nixpkgs.nixlore.dev>
In-Reply-To: <195239.rc990808168@nixpkgs.nixlore.dev>
References: <195239@nixpkgs.nixlore.dev> <195239.rc990808168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195239#discussion_r990809135
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/weechat/default.nix b/pkgs/applications/networking/irc/weechat/default.nix
> @@ -85,7 +92,7 @@ let
>            on https://nixos.org/nixpkgs/manual/#sec-weechat .
>          '';
>          license = lib.licenses.gpl3;
> -        maintainers = with lib.maintainers; [ lovek323 ];
> +        maintainers = with lib.maintainers; [ lovek323 ncfavier ];

I think we need an RFC to define the maintainer role in general and then we can aim for treewide action. I have discussed this many times with my local peers.
