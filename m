From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.python-colout: init at 0.12.0
Date: Fri, 23 Dec 2022 18:47:12 +0000
Message-ID: <197946.rc1056570683@nixpkgs.nixlore.dev>
In-Reply-To: <197946.patch.69413671614a@nixpkgs.nixlore.dev>
References: <197946@nixpkgs.nixlore.dev> <197946.patch.69413671614a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197946#discussion_r1056570683
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colout/default.nix b/pkgs/development/python-modules/colout/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  SETUPTOOLS_SCM_PRETEND_VERSION = version;
> +
> +  propagatedBuildInputs = [
> +    babel
> +    pygments
> +  ];
> +

can we have a `pythonImportsCheck = [ "colout" ];` (I suppose this is how we import it)?
