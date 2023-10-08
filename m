From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gluonts: init at 0.13.5
Date: Sun, 08 Oct 2023 09:23:28 +0000
Message-ID: <255682.rc1349659976@nixpkgs.nixlore.dev>
In-Reply-To: <255682.patch.efe2662713f1@nixpkgs.nixlore.dev>
References: <255682@nixpkgs.nixlore.dev> <255682.patch.efe2662713f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255682#discussion_r1349659976
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cpflows/default.nix b/pkgs/development/python-modules/cpflows/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +    "pyparsing"
> +    "pytz"
> +    "seaborn"
> +    "six"
> +  ];
> +
> +  pythonRemoveDeps = [
> +    "backports.functools-lru-cache"

Could we add a comment on why we need to remove this dependency ?
