From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python2Packages.pycairo: init at 1.18.2
Date: Mon, 12 Apr 2021 09:27:44 +0000
Message-ID: <119185.rc611469698@nixpkgs.nixlore.dev>
In-Reply-To: <119185.rc611289178@nixpkgs.nixlore.dev>
References: <119185@nixpkgs.nixlore.dev> <119185.rc611289178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119185#discussion_r611469698
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycairo/1.18.nix b/pkgs/development/python-modules/pycairo/1.18.nix
> @@ -0,0 +1,49 @@
> [...]
> +  ];
> +
> +  mesonFlags = [
> +    "-Dpython=${python.interpreter}"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Python 2/3 bindings for cairo";

That package also works on Python 3.
