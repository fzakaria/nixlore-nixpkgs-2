From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.leidenalg: init at 0.9.1
Date: Fri, 03 Feb 2023 00:54:23 +0000
Message-ID: <214166.rc1095240859@nixpkgs.nixlore.dev>
In-Reply-To: <214166.patch.7020787db6ba@nixpkgs.nixlore.dev>
References: <214166@nixpkgs.nixlore.dev> <214166.patch.7020787db6ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214166#discussion_r1095240859
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/leidenalg/default.nix b/pkgs/development/python-modules/leidenalg/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  ];
> +
> +  propagatedBuildInputs = [
> +    igraph
> +    igraph-c
> +  ];
> +
> +  doCheck = true;

```suggestion
```

This is `true` by default in `buildPythonPackage`.
