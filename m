From: "mofrim" <mofrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] manim: remove old manim(lib) package and init at 0.15.2
Date: Tue, 27 Apr 2021 21:59:03 +0000
Message-ID: <120479.rc621633899@nixpkgs.nixlore.dev>
In-Reply-To: <120479.rc621138574@nixpkgs.nixlore.dev>
References: <120479@nixpkgs.nixlore.dev> <120479.rc621138574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120479#discussion_r621633899
X-GitHub-Login: mofrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/manimpango/default.nix b/pkgs/development/python-modules/manimpango/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +
> +  # pangocairo is part of normal cairo-package, so remove corresponding deps
> +  # from setup.py
> +  patches = [ ./pangocairo.patch ];
> +
> +  # checks fail until manim is installed
> +  doCheck = false;
> +  checkInputs = [ pytestCheckHook ];

fixed
