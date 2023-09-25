From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] controku: init at 1.1.0
Date: Mon, 25 Sep 2023 19:55:59 +0000
Message-ID: <256009.rc1336329214@nixpkgs.nixlore.dev>
In-Reply-To: <256009.patch.8a918ddc4895@nixpkgs.nixlore.dev>
References: <256009@nixpkgs.nixlore.dev> <256009.patch.8a918ddc4895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256009#discussion_r1336329214
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/controku/default.nix b/pkgs/development/python-modules/controku/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    requests
> +    ssdpy
> +  ] ++ lib.optionals buildApplication [
> +    gtk3
> +    appdirs
> +    pygobject3
> +  ];
> +



This is missing a pythonImportsCheck
