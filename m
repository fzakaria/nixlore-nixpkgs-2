From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pygraphviz: 1.6 -> 1.7
Date: Sun, 14 Feb 2021 02:47:25 +0000
Message-ID: <113040.rc575743384@nixpkgs.nixlore.dev>
In-Reply-To: <113040.patch.9ce6f961f4b9@nixpkgs.nixlore.dev>
References: <113040@nixpkgs.nixlore.dev> <113040.patch.9ce6f961f4b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113040#discussion_r575743384
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygraphviz/default.nix b/pkgs/development/python-modules/pygraphviz/default.nix
> @@ -1,40 +1,54 @@
> [...]
> +
> +  buildInputs = [
> +    graphviz
> +  ];
> +
> +  checkInputs = [
> +    pytest
> +  ];

```suggestion
  nativeBuildInputs = [ pkg-config ];

  buildInputs = [ graphviz ];

  checkInputs = [ pytest ];
```
