From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dataset: init at 1.5.2
Date: Wed, 25 Aug 2021 11:30:14 +0000
Message-ID: <125144.rc695661905@nixpkgs.nixlore.dev>
In-Reply-To: <125144.rc642776446@nixpkgs.nixlore.dev>
References: <125144@nixpkgs.nixlore.dev> <125144.rc642776446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125144#discussion_r695661905
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dataset/default.nix b/pkgs/development/python-modules/dataset/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    sha256 = "0q7gvs5dnhv2hah784gx2kqxzna20apphbc9k5j9vmxvn4k34ghc";
> +  };
> +
> +  propagatedBuildInputs = [
> +    sqlalchemy alembic banal
> +  ];
> +
> +  doCheck = false;

Please add a comment with an explanation.
