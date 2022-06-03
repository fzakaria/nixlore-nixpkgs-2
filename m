From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] healthchecks: init at 2.2.1
Date: Fri, 03 Jun 2022 10:59:27 +0000
Message-ID: <175919.rc888841861@nixpkgs.nixlore.dev>
In-Reply-To: <175919.r994761601@nixpkgs.nixlore.dev>
References: <175919@nixpkgs.nixlore.dev> <175919.r994761601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175919#discussion_r888841861
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-paramlinks/default.nix b/pkgs/development/python-modules/sphinx-paramlinks/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-n3v/qfQZeqYDaQWMChPKXnqpOOhMBkPjANNBu+L0lYo=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    sphinx
> +  ];

```suggestion
  ];

  # no tests
  doCheck = false;
```
