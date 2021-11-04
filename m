From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/agate: init
Date: Thu, 04 Nov 2021 15:44:41 +0000
Message-ID: <141650.rc742965802@nixpkgs.nixlore.dev>
In-Reply-To: <141650@nixpkgs.nixlore.dev>
References: <141650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141650#discussion_r742965802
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

does this need a fixed uid across all nixos installations? user and group ids can be allocated dynamically by the systemd and remain consistent, cf https://github.com/NixOS/rfcs/pull/52
