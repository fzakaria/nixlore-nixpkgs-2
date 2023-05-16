From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3: add some modules
Date: Tue, 16 May 2023 10:06:02 +0000
Message-ID: <230370.rc1194931166@nixpkgs.nixlore.dev>
In-Reply-To: <230370.rc1194917261@nixpkgs.nixlore.dev>
References: <230370@nixpkgs.nixlore.dev> <230370.rc1194917261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230370#discussion_r1194931166
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openapi-python-client/default.nix b/pkgs/development/python-modules/openapi-python-client/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +  ];
> +
> +  propagatedBuildInputs = [
> +    autoflake
> +    black
> +    isort
> +    pydantic
> +  ];

I don't do python development, so I don't know which package are related to linters.
I'm just trying to replicate what I see elsewhere.
Thanks for your patience with this.
