From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flask-mysqldb: init at 2.0.0
Date: Thu, 05 Oct 2023 20:23:04 +0000
Message-ID: <258288.rc1347928616@nixpkgs.nixlore.dev>
In-Reply-To: <258288.rc1343364470@nixpkgs.nixlore.dev>
References: <258288@nixpkgs.nixlore.dev> <258288.rc1343364470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258288#discussion_r1347928616
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-mysqldb/default.nix b/pkgs/development/python-modules/flask-mysqldb/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +, flask
> +, mysqlclient
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "flask-mysqldb";
> +  version = "1.0.1";
> +  format = "setuptools";

Thanks for the hint! I use the new parameter now.
