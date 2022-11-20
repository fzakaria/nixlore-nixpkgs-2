From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add goeland module
Date: Sun, 20 Nov 2022 06:12:27 +0000
Message-ID: <199755.rc1027231800@nixpkgs.nixlore.dev>
In-Reply-To: <199755@nixpkgs.nixlore.dev>
References: <199755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199755#discussion_r1027231800
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -666,6 +667,7 @@ in
>        rstudio-server = 324;
>        localtimed = 325;
>        automatic-timezoned = 326;
> +      goeland = 327;

We no longer want to add new IDs here unless absolutely necessary. Can we just use users.users?
