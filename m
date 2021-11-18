From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gistyc: init at 1.3
Date: Thu, 18 Nov 2021 17:43:59 +0000
Message-ID: <146454.rc752481401@nixpkgs.nixlore.dev>
In-Reply-To: <146454.patch.3eaa93c722a6@nixpkgs.nixlore.dev>
References: <146454@nixpkgs.nixlore.dev> <146454.patch.3eaa93c722a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146454#discussion_r752481401
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gistyc/default.nix b/pkgs/development/python-modules/gistyc/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    hash = "sha256-WVK45U9e3qyZFi9wSRHNi9+1u4TetlZkYXAZN7LVqhE=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    certifi
> +    click
> +    requests
> +  ];

You are missing a pythonImportsCheck and a optional checkPhase.
