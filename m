From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-bootstrap5: init at 23.3
Date: Tue, 08 Aug 2023 13:26:30 +0000
Message-ID: <247896.rc1287118149@nixpkgs.nixlore.dev>
In-Reply-To: <247896.rc1287113295@nixpkgs.nixlore.dev>
References: <247896@nixpkgs.nixlore.dev> <247896.rc1287113295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247896#discussion_r1287118149
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-bootstrap5/default.nix b/pkgs/development/python-modules/django-bootstrap5/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +, django
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "django-bootstrap5";
> +  version = "23.3";
> +  format = "pyproject";
> +

Fixed
