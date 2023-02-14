From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/{consul-template,vault-agent}: init
Date: Tue, 14 Feb 2023 09:37:08 +0000
Message-ID: <216230.rc1105534322@nixpkgs.nixlore.dev>
In-Reply-To: <216230.r1297178911@nixpkgs.nixlore.dev>
References: <216230@nixpkgs.nixlore.dev> <216230.r1297178911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216230#discussion_r1105534322
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -356,6 +356,7 @@ in
>        rstudio-server = 324;
>        localtimed = 325;
>        automatic-timezoned = 326;
> +      vault-agent = 327;

static uids/gids should be avoided if at all possible since they're scarce and dynamic assignment (distinct from DynamicUser!) is usually sufficient.
