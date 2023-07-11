From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autorandr: 1.13.3 -> 1.14
Date: Tue, 11 Jul 2023 22:46:01 +0000
Message-ID: <242917.rc1260357467@nixpkgs.nixlore.dev>
In-Reply-To: <242917.rc1260351278@nixpkgs.nixlore.dev>
References: <242917@nixpkgs.nixlore.dev> <242917.rc1260351278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242917#discussion_r1260357467
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/autorandr/default.nix b/pkgs/tools/misc/autorandr/default.nix
> @@ -5,13 +5,21 @@
> [...]
> +    owner = "phillipberndt";
> +    repo = "autorandr";
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-Ru3nQF0DB98rKSew6QtxAZQEB/9nVlIelNX3M7bNYHk=";
> +  };
> +
>    nativeBuildInputs = [ installShellFiles desktop-file-utils ];
>    propagatedBuildInputs = [ python3Packages.packaging ];

Good point. Fixed.
