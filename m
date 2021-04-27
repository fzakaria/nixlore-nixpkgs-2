From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.openapi-spec-validator: add missing dependency on openapi-schema-validator
Date: Tue, 27 Apr 2021 10:10:30 +0000
Message-ID: <120793.rc621066598@nixpkgs.nixlore.dev>
In-Reply-To: <120793.patch.c52c7fb467d0@nixpkgs.nixlore.dev>
References: <120793@nixpkgs.nixlore.dev> <120793.patch.c52c7fb467d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120793#discussion_r621066598
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rfc3339-validator/default.nix b/pkgs/development/python-modules/rfc3339-validator/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    inherit version;
> +    sha256 = "7a578aa0740e9ee2b48356fe1f347139190c4c72e27f303b3617054efd15df32";
> +  };
> +
> +  propagatedBuildInputs = [ six ];
> +
> +  checkInputs = [ pytestCheckHook hypothesis strict-rfc3339 ];
> +

Missing pythonImportsCheck.
