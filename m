From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] powerdns-admin: 0.2.3 -> 0.2.4
Date: Fri, 17 Dec 2021 19:10:12 +0000
Message-ID: <151116.rc771637412@nixpkgs.nixlore.dev>
In-Reply-To: <151116.patch.b224518f5993@nixpkgs.nixlore.dev>
References: <151116@nixpkgs.nixlore.dev> <151116.patch.b224518f5993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151116#discussion_r771637412
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/powerdns-admin/default.nix b/pkgs/applications/networking/powerdns-admin/default.nix
> @@ -22,7 +22,7 @@ let
>    };
>  
>    pythonDeps = with python.pkgs; [
> -    flask flask_assets flask_login flask_sqlalchemy flask_migrate flask-seasurf flask_mail flask-sslify
> +    flask flask_assets flask_login flask_sqlalchemy flask_migrate flask-seasurf flask_mail flask-sslify flask-session

`flask-session` could be before `flask-sslify` to keep the alphabetical order :)
