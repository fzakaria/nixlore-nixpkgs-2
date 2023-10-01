From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flask-mysqldb: init at 2.0.0
Date: Sun, 01 Oct 2023 09:11:16 +0000
Message-ID: <258288.rc1342104431@nixpkgs.nixlore.dev>
In-Reply-To: <258288.rc1342097970@nixpkgs.nixlore.dev>
References: <258288@nixpkgs.nixlore.dev> <258288.rc1342097970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258288#discussion_r1342104431
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-mysqldb/default.nix b/pkgs/development/python-modules/flask-mysqldb/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  pythonImportsCheck = [
> +    "flask_mysqldb"
> +  ];
> +
> +  meta = with lib; {
> +    description = "MySQL connection support for Flask";
> +    homepage = "https://github.com/alexferl/flask-mysqldb";

Fixed.
