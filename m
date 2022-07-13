From: "yl3dy" <yl3dy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boron: init at 2.0.8
Date: Wed, 13 Jul 2022 08:01:55 +0000
Message-ID: <180865.rc919772163@nixpkgs.nixlore.dev>
In-Reply-To: <180865.patch.a8b27f7fd36d@nixpkgs.nixlore.dev>
References: <180865@nixpkgs.nixlore.dev> <180865.patch.a8b27f7fd36d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180865#discussion_r919772163
X-GitHub-Login: yl3dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/boron/default.nix b/pkgs/development/interpreters/boron/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  ];
> +
> +  installTargets = "install install-dev";
> +
> +  meta = with lib; {
> +    homepage = "http://urlan.sourceforge.net/boron/";
> +    description = "Scripting language and C library useful for building DSLs";
> +    license = licenses.gpl3Plus;

The license is actually not GPLv3+ but LGPLv3, as stated in the README, totally missed the first time.
