From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pika: init at 0.0.12
Date: Fri, 08 Jul 2022 01:31:09 +0000
Message-ID: <179763.rc916390884@nixpkgs.nixlore.dev>
In-Reply-To: <179763.patch.c4dfae243b70@nixpkgs.nixlore.dev>
References: <179763@nixpkgs.nixlore.dev> <179763.patch.c4dfae243b70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179763#discussion_r916390884
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4313,6 +4313,8 @@ with pkgs;
>  
>    piglit = callPackage ../tools/graphics/piglit { };
>  
> +  pika = callPackage ../tools/misc/pika { };

It should be `applications/graphics`, don't you think?
