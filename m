From: "firefly-cpp" <firefly-cpp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.succulent: init at 0.2.3
Date: Fri, 30 Jun 2023 08:09:48 +0000
Message-ID: <240097.rc1247572662@nixpkgs.nixlore.dev>
In-Reply-To: <240097.rc1244224870@nixpkgs.nixlore.dev>
References: <240097@nixpkgs.nixlore.dev> <240097.rc1244224870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240097#discussion_r1247572662
X-GitHub-Login: firefly-cpp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/succulent/default.nix b/pkgs/development/python-modules/succulent/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    pyyaml
> +  ];
> +
> +  # create flask and pandas versions consistent
> +  preBuild = ''
> +    toml-adapt -path pyproject.toml -a change -dep flask -ver X
> +    toml-adapt -path pyproject.toml -a change -dep pandas -ver X
> +  '';

Thanks. Fixed now.
