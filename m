From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.ronin: init at 1.1.1
Date: Mon, 05 Apr 2021 16:57:12 +0000
Message-ID: <117860.rc607201064@nixpkgs.nixlore.dev>
In-Reply-To: <117860.rc606420440@nixpkgs.nixlore.dev>
References: <117860@nixpkgs.nixlore.dev> <117860.rc606420440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117860#discussion_r607201064
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ronin/default.nix b/pkgs/development/python-modules/ronin/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    colorama
> +    glob2
> +  ];
> +
> +  pythonImportsCheck = [
> +    "blessings"
> +    "colorama"
> +    "glob2"

That is the correct usage you described.
