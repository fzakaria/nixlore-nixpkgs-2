From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/top-level: init expression for haskell-updates jobset
Date: Sun, 02 May 2021 11:47:41 +0000
Message-ID: <121407.rc624681349@nixpkgs.nixlore.dev>
In-Reply-To: <121407.patch.233682cf1e5b@nixpkgs.nixlore.dev>
References: <121407@nixpkgs.nixlore.dev> <121407.patch.233682cf1e5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121407#discussion_r624681349
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
> @@ -0,0 +1,209 @@
> [...]
> +        # haskell packages maintained by @peti
> +        # imported from the old hydra jobset
> +        jobs.haskellPackages.hopenssl
> +        jobs.haskellPackages.hsemail
> +        jobs.haskellPackages.hsyslog
> +      ];
> +    };
> +    maintained = pkgs.releaseTools.aggregate {

What are the consequences of a build failure for packages in this category? Does that mean someone has to look? Mind specifying that here (in the description).
