From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.semver: 2.8.1 -> 2.10.2
Date: Thu, 02 Jul 2020 14:36:07 +0000
Message-ID: <91982.rc449048408@nixpkgs.nixlore.dev>
In-Reply-To: <91982.patch.8ec02758c086@nixpkgs.nixlore.dev>
References: <91982@nixpkgs.nixlore.dev> <91982.patch.8ec02758c086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91982#discussion_r449048408
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-appbuilder/default.nix b/pkgs/development/python-modules/flask-appbuilder/default.nix
> @@ -66,7 +66,8 @@ buildPythonPackage rec {
>        --replace "marshmallow>=2.18.0, <4.0.0" "marshmallow" \
>        --replace "PyJWT>=1.7.1" "PyJWT" \
>        --replace "Flask-SQLAlchemy>=2.4, <3" "Flask-SQLAlchemy" \
> -      --replace "Flask-JWT-Extended>=3.18, <4" "Flask-JWT-Extended"
> +      --replace "Flask-JWT-Extended>=3.18, <4" "Flask-JWT-Extended" \
> +      --replace "Flask-Login>=0.3, <0.5" "Flask-Login"
>    '';

Thanks so much for fixing this!

Resolves https://github.com/NixOS/nixpkgs/issues/89746
