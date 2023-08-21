From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.dagger-io: init at 0.6.1
Date: Mon, 21 Aug 2023 08:54:30 +0000
Message-ID: <236916.rc1299819404@nixpkgs.nixlore.dev>
In-Reply-To: <236916.rc1256463434@nixpkgs.nixlore.dev>
References: <236916@nixpkgs.nixlore.dev> <236916.rc1256463434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236916#discussion_r1299819404
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dagger-io/default.nix b/pkgs/development/python-modules/dagger-io/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    beartype
> +    cattrs
> +    colorama
> +    gql
> +    graphql-core
> +    httpx
> +    platformdirs
> +    poetry-core

`poetry-core` should go to `nativeBuildInputs` since it is a build-time only dependency.
