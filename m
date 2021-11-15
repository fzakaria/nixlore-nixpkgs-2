From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/agate: init
Date: Mon, 15 Nov 2021 18:00:31 +0000
Message-ID: <141650.rc749561951@nixpkgs.nixlore.dev>
In-Reply-To: <141650.rc742965802@nixpkgs.nixlore.dev>
References: <141650@nixpkgs.nixlore.dev> <141650.rc742965802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141650#discussion_r749561951
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -351,6 +351,7 @@ in
>        hqplayer = 319;
>        moonraker = 320;
>        distcc = 321;
> +      agate = 322;

with `DynamicUser` set in the service this (and the matching group entry) shouldn't be necessary anymore
