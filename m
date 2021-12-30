From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.{django-redis,redis,hiredis,packaging,lz4}: update and refactor
Date: Thu, 30 Dec 2021 23:02:12 +0000
Message-ID: <152550.rc776887063@nixpkgs.nixlore.dev>
In-Reply-To: <152550.patch.5c8e26550e9e@nixpkgs.nixlore.dev>
References: <152550@nixpkgs.nixlore.dev> <152550.patch.5c8e26550e9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152550#discussion_r776887063
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lz4/default.nix b/pkgs/development/python-modules/lz4/default.nix
> @@ -1,41 +1,68 @@
> [...]
> +  ];
> +
> +  checkInputs = [
> +    pytestCheckHook
> +    psutil
> +  ];
> +
> +  # leave build directory, so the built lz4 version gets imported

Do you mean "the installed version"?
