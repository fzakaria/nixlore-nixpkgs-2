From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bio-bigfile: init 1.07
Date: Wed, 05 Jul 2023 12:37:25 +0000
Message-ID: <186462.rc1253045536@nixpkgs.nixlore.dev>
In-Reply-To: <186462.patch.75fc8ae0f438@nixpkgs.nixlore.dev>
References: <186462@nixpkgs.nixlore.dev> <186462.patch.75fc8ae0f438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186462#discussion_r1253045536
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/perl-modules/Bio-BigFile/default.nix b/pkgs/development/perl-modules/Bio-BigFile/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  };
> +
> +  buildInputs = [ BioPerl IOString libpng libmysqlclient openssl ];
> +
> +  perlPreHook = ''
> +    export KENT_SRC=${kent}/
> +    echo $KENT_SRC
> +    # export MACHTYPE=$(uname -m)

```suggestion
```
