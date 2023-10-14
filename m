From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mariadb: 1.1.4 -> 1.1.7
Date: Sat, 14 Oct 2023 02:42:41 +0000
Message-ID: <259041.rc1359072551@nixpkgs.nixlore.dev>
In-Reply-To: <259041.patch.686f7c95a783@nixpkgs.nixlore.dev>
References: <259041@nixpkgs.nixlore.dev> <259041.patch.686f7c95a783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259041#discussion_r1359072551
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mariadb/default.nix b/pkgs/development/python-modules/mariadb/default.nix
> @@ -1,19 +1,33 @@
> [...]
>  
>    nativeBuildInputs = [
>      libmysqlclient
> +    setuptools
> +  ];
> +
> +  propagatedBuildInputs = [
> +    packaging

I think `packaging` should go to `nativeBuildInputs`.
