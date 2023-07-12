From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] collision: init at 3.5.0
Date: Wed, 12 Jul 2023 19:28:37 +0000
Message-ID: <242681.rc1261639620@nixpkgs.nixlore.dev>
In-Reply-To: <242681.rc1261590464@nixpkgs.nixlore.dev>
References: <242681@nixpkgs.nixlore.dev> <242681.rc1261590464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242681#discussion_r1261639620
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/collision/default.nix b/pkgs/applications/misc/collision/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +
> +    doCheck = false;
> +    doInstallCheck = false;
> +
> +    buildPhase = ''
> +      cd lib
> +      for dep in *; do
> +        if [ -d "$dep" ]; then

Added in https://github.com/NixOS/nixpkgs/commit/9c1cd513a09b5380ac72043e690390c54590a6bb
