From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.mypy-zope: init 0.3.2
Date: Wed, 06 Oct 2021 19:27:02 +0000
Message-ID: <140627.rc723611851@nixpkgs.nixlore.dev>
In-Reply-To: <140627.rc723611031@nixpkgs.nixlore.dev>
References: <140627@nixpkgs.nixlore.dev> <140627.rc723611031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140627#discussion_r723611851
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mypy/default.nix b/pkgs/development/python-modules/mypy/default.nix
> @@ -1,28 +1,62 @@
> [...]
> +    types-typed-ast
> +  ];
> +
> +  propagatedBuildInputs = [
> +    mypy-extensions
> +    psutil
> +    toml
> +    tomli

Update: You were right. `toml` was not necessary. I have removed it.
