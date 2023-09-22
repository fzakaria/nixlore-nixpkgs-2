From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webcord-vencord: override electron to use electron_24
Date: Fri, 22 Sep 2023 13:15:20 +0000
Message-ID: <255802.rc1334366410@nixpkgs.nixlore.dev>
In-Reply-To: <255802.patch.8fd63b1c8c59@nixpkgs.nixlore.dev>
References: <255802@nixpkgs.nixlore.dev> <255802.patch.8fd63b1c8c59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255802#discussion_r1334366410
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/webcord/webcord-vencord/default.nix b/pkgs/applications/networking/instant-messengers/webcord/webcord-vencord/default.nix
> @@ -2,9 +2,12 @@
>  , substituteAll
>  , lib
>  , vencord-web-extension
> +, electron_24

this probably can be replaced with `electron ? electron_24` in order to get rid of the redundant let in
