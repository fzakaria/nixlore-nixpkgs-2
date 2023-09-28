From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.walrus: init at 0.9.3
Date: Thu, 28 Sep 2023 14:31:16 +0000
Message-ID: <257655.rc1340248529@nixpkgs.nixlore.dev>
In-Reply-To: <257655.patch.c890002d6853@nixpkgs.nixlore.dev>
References: <257655@nixpkgs.nixlore.dev> <257655.patch.c890002d6853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257655#discussion_r1340248529
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/walrus/default.nix b/pkgs/development/python-modules/walrus/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [
> +    redis
> +  ];
> +
> +  # requires redis instance running
> +  doCheck = false;

We may be able to run tests like `django-redis`.
https://github.com/NixOS/nixpkgs/blob/6500b4580c2a1f3d0f980d32d285739d8e156d92/pkgs/development/python-modules/django-redis/default.nix#L55C8-L62
