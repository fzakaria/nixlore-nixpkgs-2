From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cobang: init at 0.9.6
Date: Fri, 04 Mar 2022 22:59:44 +0000
Message-ID: <149729.rc819972280@nixpkgs.nixlore.dev>
In-Reply-To: <149729.patch.0d6e09575562@nixpkgs.nixlore.dev>
References: <149729@nixpkgs.nixlore.dev> <149729.patch.0d6e09575562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149729#discussion_r819972280
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-zbar/default.nix b/pkgs/development/python-modules/python-zbar/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  preBuild = ''
> +    cd python
> +  '';
> +
> +  pythonImportsCheck = [ "zbar" ];
> +
> +  # Three of the tests are failing
> +  doCheck = false;

Why do we not disable those 3?
