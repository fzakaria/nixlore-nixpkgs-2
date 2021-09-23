From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.flask-migrate: fix build
Date: Thu, 23 Sep 2021 21:21:34 +0000
Message-ID: <138415.rc715164351@nixpkgs.nixlore.dev>
In-Reply-To: <138415.patch.38d1ee33e999@nixpkgs.nixlore.dev>
References: <138415@nixpkgs.nixlore.dev> <138415.patch.38d1ee33e999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138415#discussion_r715164351
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-migrate/default.nix b/pkgs/development/python-modules/flask-migrate/default.nix
> @@ -1,25 +1,47 @@
> [...]
>    '';
>  
>    meta = with lib; {
>      description = "SQLAlchemy database migrations for Flask applications using Alembic";
> -    license = licenses.mit;
>      homepage = "https://github.com/miguelgrinberg/Flask-Migrate";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ ];

Would you be willing to be a maintainer?
