From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dataset: init at 1.5.2
Date: Tue, 01 Jun 2021 04:40:12 +0000
Message-ID: <125144.rc642776446@nixpkgs.nixlore.dev>
In-Reply-To: <125144.patch.c125daf8a21f@nixpkgs.nixlore.dev>
References: <125144@nixpkgs.nixlore.dev> <125144.patch.c125daf8a21f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125144#discussion_r642776446
X-GitHub-Login: legendofmiracles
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

Why are you disabling tests? A comment would be useful.
And if there's an error, can you maybe send it here?
