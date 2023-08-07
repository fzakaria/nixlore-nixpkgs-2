From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.pytest-postgresql: init at 4.1.1
Date: Mon, 07 Aug 2023 19:46:44 +0000
Message-ID: <206074.rc1286324385@nixpkgs.nixlore.dev>
In-Reply-To: <206074.patch.b51fce062eba@nixpkgs.nixlore.dev>
References: <206074@nixpkgs.nixlore.dev> <206074.patch.b51fce062eba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206074#discussion_r1286324385
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/port-for/default.nix b/pkgs/development/python-modules/port-for/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  pname = "port-for";
> +  version = "0.6.2";
> +  format = "pyproject";
> +
> +  src = fetchFromGitHub {
> +    owner = "kmike";
> +    repo = "port-for";
> +    rev = "v${version}";

```suggestion
    rev = "refs/tags/v${version}";
```
