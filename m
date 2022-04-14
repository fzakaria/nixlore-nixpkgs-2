From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.brother: 1.1.0 -> 1.2.0
Date: Thu, 14 Apr 2022 11:45:51 +0000
Message-ID: <168607.rc850362288@nixpkgs.nixlore.dev>
In-Reply-To: <168607.patch.d36ab13695f7@nixpkgs.nixlore.dev>
References: <168607@nixpkgs.nixlore.dev> <168607.patch.d36ab13695f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168607#discussion_r850362288
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysnmp-pysmi/default.nix b/pkgs/development/python-modules/pysnmp-pysmi/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  ];
> +
> +  propagatedBuildInputs = [
> +    ply
> +    requests
> +  ];
> +
> +  # Circular dependency

```suggestion
  # Circular dependency with ...
```
