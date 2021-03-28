From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.labmath: init at 1.2.0
Date: Sun, 28 Mar 2021 16:52:01 +0000
Message-ID: <117882.rc602902648@nixpkgs.nixlore.dev>
In-Reply-To: <117882.patch.3db86c9aaa0a@nixpkgs.nixlore.dev>
References: <117882@nixpkgs.nixlore.dev> <117882.patch.3db86c9aaa0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117882#discussion_r602902648
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/labmath/default.nix b/pkgs/development/python-modules/labmath/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  pythonImportsCheck = [ "labmath" ];
> +
> +  meta = with lib; {
> +    homepage = "https://pypi.org/project/labmath";
> +    description = "Module for basic math in the general vicinity of computational number theory";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ siraben ];
> +    platforms = platforms.all;

```suggestion
```

set by buildPythonPackage to the platforms python supports.
