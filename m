From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.pytest-postgresql: init at 4.1.1
Date: Mon, 07 Aug 2023 19:44:45 +0000
Message-ID: <206074.rc1286323025@nixpkgs.nixlore.dev>
In-Reply-To: <206074.patch.8f211dba42a9@nixpkgs.nixlore.dev>
References: <206074@nixpkgs.nixlore.dev> <206074.patch.8f211dba42a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206074#discussion_r1286323025
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mirakuru/default.nix b/pkgs/development/python-modules/mirakuru/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    repo = "mirakuru";
> +    rev = "v${version}";
> +    hash = "sha256-0z7Qq0BQV7criQqqK0I9/Rm0u1qa1EQJ+06+oXAl+M0=";
> +  };
> +
> +  nativeBuildInputs = [setuptools];
> +
> +  propagatedBuildInputs = [psutil];

```suggestion
  nativeBuildInputs = [ setuptools ];

  propagatedBuildInputs = [ psutil ];
```
