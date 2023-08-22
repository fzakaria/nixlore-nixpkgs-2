From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pip: generate and install man pages
Date: Tue, 22 Aug 2023 07:36:34 +0000
Message-ID: <250398.rc1301158271@nixpkgs.nixlore.dev>
In-Reply-To: <250398@nixpkgs.nixlore.dev>
References: <250398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250398#discussion_r1301158271
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxcontrib-towncrier/default.nix b/pkgs/development/python-modules/sphinxcontrib-towncrier/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  version = "0.3.2a0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-fPGKycE1M//9t5TasnjGrYRfjIW/pWlC66B31UOIX6Y=";
> +  };
> +
> +  propagatedBuildInputs = [ sphinx towncrier tomli ];

Nit:

```suggestion
  propagatedBuildInputs = [
    sphinx
    towncrier
    tomli
  ];
```
