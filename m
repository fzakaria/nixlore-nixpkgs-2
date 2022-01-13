From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pgadmin4: init at 6.3
Date: Thu, 13 Jan 2022 12:45:37 +0000
Message-ID: <154764.rc783924195@nixpkgs.nixlore.dev>
In-Reply-To: <154764.r851662817@nixpkgs.nixlore.dev>
References: <154764@nixpkgs.nixlore.dev> <154764.r851662817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154764#discussion_r783924195
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dnspython/default.nix b/pkgs/development/python-modules/dnspython/default.nix
> @@ -2,21 +2,26 @@
> [...]
>  
>    # needs networking for some tests
>    doCheck = false;
> +
> +  propagatedBuildInputs = [
> +    python3Packages.setuptools-scm
> +  ];
>    pythonImportsCheck = [ "dns" ];

```suggestion
  nativeBuildInputs = [
    setuptools-scm
  ];

  pythonImportsCheck = [ "dns" ];
```
