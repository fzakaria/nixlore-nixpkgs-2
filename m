From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.ronin: init at 1.1.1
Date: Sun, 28 Mar 2021 05:42:25 +0000
Message-ID: <117860.rc602834874@nixpkgs.nixlore.dev>
In-Reply-To: <117860.patch.34da7899c52e@nixpkgs.nixlore.dev>
References: <117860@nixpkgs.nixlore.dev> <117860.patch.34da7899c52e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117860#discussion_r602834874
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ronin/default.nix b/pkgs/development/python-modules/ronin/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [
> +    blessings
> +    colorama
> +    glob2
> +  ];
> +

Missing a pythonImportsCheck and checkPhase.
