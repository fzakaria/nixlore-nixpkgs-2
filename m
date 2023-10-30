From: "dominikh" <dominikh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autobrr: add package/module/test for the application autobrr
Date: Mon, 30 Oct 2023 15:12:47 +0000
Message-ID: <239107.rc1376390511@nixpkgs.nixlore.dev>
In-Reply-To: <239107.patch.ec819ab58ac9@nixpkgs.nixlore.dev>
References: <239107@nixpkgs.nixlore.dev> <239107.patch.ec819ab58ac9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239107#discussion_r1376390511
X-GitHub-Login: dominikh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -356,7 +356,7 @@ in
>        rstudio-server = 324;
>        localtimed = 325;
>        automatic-timezoned = 326;
> -
> +      autobrr = 326;

Should this be `327`?
