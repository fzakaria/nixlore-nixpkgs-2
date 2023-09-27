From: "mjm" <mjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] controku: init at 1.1.0
Date: Wed, 27 Sep 2023 05:47:03 +0000
Message-ID: <256009.rc1338071473@nixpkgs.nixlore.dev>
In-Reply-To: <256009.rc1336329214@nixpkgs.nixlore.dev>
References: <256009@nixpkgs.nixlore.dev> <256009.rc1336329214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256009#discussion_r1338071473
X-GitHub-Login: mjm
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

Added!
