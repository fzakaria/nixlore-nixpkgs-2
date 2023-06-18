From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.dagger-io: init at 0.6.1
Date: Sun, 18 Jun 2023 14:08:21 +0000
Message-ID: <236916.rc1233312800@nixpkgs.nixlore.dev>
In-Reply-To: <236916.patch.6096314f9cab@nixpkgs.nixlore.dev>
References: <236916@nixpkgs.nixlore.dev> <236916.patch.6096314f9cab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236916#discussion_r1233312800
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dagger-io/default.nix b/pkgs/development/python-modules/dagger-io/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    platformdirs
> +    typing-extensions
> +    rich
> +    typer
> +    strawberry-graphql
> +    shellingham
> +    colorama
> +  ];

you are missing meta attributes see for example [here](https://github.com/NixOS/nixpkgs/blob/e83cd1fb00098aec91ff5af33a8513804ca95eb9/pkgs/development/python-modules/django-leaflet/default.nix#L32-L38)
