From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] tandoor-recipes: init at 1.4.1
Date: Sun, 25 Sep 2022 21:16:19 +0000
Message-ID: <191532.rc979462272@nixpkgs.nixlore.dev>
In-Reply-To: <191532.rc978847362@nixpkgs.nixlore.dev>
References: <191532@nixpkgs.nixlore.dev> <191532.rc978847362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191532#discussion_r979462272
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/tandoor-recipes.nix b/nixos/modules/services/misc/tandoor-recipes.nix
> @@ -0,0 +1,147 @@
> [...]
> +      };
> +
> +      wantedBy = [ "multi-user.target" ];
> +
> +      preStart = ''
> +        ln -sf ${manage} tandoor-recipes-manage
> +
> +        # Auto-migrate on first run or if the package has changed

I didn't look at paperless but could be that it has the same problem.
