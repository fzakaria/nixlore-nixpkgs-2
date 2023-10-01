From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flask-mysqldb: init at 2.0.0
Date: Sun, 01 Oct 2023 08:22:17 +0000
Message-ID: <258288.rc1342097950@nixpkgs.nixlore.dev>
In-Reply-To: <258288.patch.122d004b66e3@nixpkgs.nixlore.dev>
References: <258288@nixpkgs.nixlore.dev> <258288.patch.122d004b66e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258288#discussion_r1342097950
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-mysqldb/default.nix b/pkgs/development/python-modules/flask-mysqldb/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    flask
> +    mysqlclient
> +  ];
> +
> +  pythonImportsCheck = [
> +    "flask_mysqldb"
> +  ];
> +

Module has no unittests.

```suggestion

  # Module has no tests
  doCheck = false;
```
