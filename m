From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytest-reverse: init at 1.7.0
Date: Thu, 21 Sep 2023 12:33:09 +0000
Message-ID: <256474.rc1332979042@nixpkgs.nixlore.dev>
In-Reply-To: <256474.patch.b25543f889b9@nixpkgs.nixlore.dev>
References: <256474@nixpkgs.nixlore.dev> <256474.patch.b25543f889b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256474#discussion_r1332979042
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-reverse/default.nix b/pkgs/development/python-modules/pytest-reverse/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    hash = "sha256-r0aSbUgArHQkpaXUvMT6oyOxEliQRtSGuDt4IILzhH4=";
> +  };
> +
> +  nativeBuildInputs = [
> +    setuptools
> +  ];
> +
> +  propagatedBuildInputs = [ pytest ];

```suggestion
  buildInputs = [ pytest ];
```
we don't do that to easily downgrade pytest
