From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.obspy: init at 1.2.2
Date: Sat, 02 Oct 2021 10:42:28 +0000
Message-ID: <140233.rc720662743@nixpkgs.nixlore.dev>
In-Reply-To: <140233.patch.925e11b83225@nixpkgs.nixlore.dev>
References: <140233@nixpkgs.nixlore.dev> <140233.patch.925e11b83225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140233#discussion_r720662743
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/obspy/default.nix b/pkgs/development/python-modules/obspy/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    lxml
> +    matplotlib
> +    numpy
> +    requests
> +    scipy
> +    sqlalchemy
> +  ];
> +

Could we have a `pythonImportsCheck` if we're not going to have the tests enabled?
