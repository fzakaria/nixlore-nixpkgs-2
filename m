From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audiobookshelf: init module
Date: Fri, 29 Sep 2023 10:06:39 +0000
Message-ID: <258012.rc1341167031@nixpkgs.nixlore.dev>
In-Reply-To: <258012.r1650474678@nixpkgs.nixlore.dev>
References: <258012@nixpkgs.nixlore.dev> <258012.r1650474678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258012#discussion_r1341167031
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -666,6 +667,7 @@ in
>        rstudio-server = 324;
>        localtimed = 325;
>        automatic-timezoned = 326;
> +      audiobookshelf = 327;

No need for static uid, those are legacy.

Just declare `users.groups.audiobookshelf` without it.
