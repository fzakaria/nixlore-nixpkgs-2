From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bigeye-cli: init at 0.3.42
Date: Thu, 14 Sep 2023 02:26:27 +0000
Message-ID: <255043.rc1325274544@nixpkgs.nixlore.dev>
In-Reply-To: <255043.patch.4aca9bab5897@nixpkgs.nixlore.dev>
References: <255043@nixpkgs.nixlore.dev> <255043.patch.4aca9bab5897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255043#discussion_r1325274544
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydantic-yaml/default.nix b/pkgs/development/python-modules/pydantic-yaml/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  # no tests
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Adds some YAML functionality to the excellent `pydantic` library.";
> +    homepage = "https://pypi.org/project/pydantic-yaml/";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ hexa ];

This should be yourself.
