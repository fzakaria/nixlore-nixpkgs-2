From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.schemdraw: init at 0.16, add dependencies
Date: Wed, 05 Apr 2023 23:14:23 +0000
Message-ID: <222012.rc1159114546@nixpkgs.nixlore.dev>
In-Reply-To: <222012.patch.a46fe14c908d@nixpkgs.nixlore.dev>
References: <222012@nixpkgs.nixlore.dev> <222012.patch.a46fe14c908d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222012#discussion_r1159114546
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/latex2mathml/default.nix b/pkgs/development/python-modules/latex2mathml/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  version = "3.75.2";
> +
> +  disabled = pythonOlder "3.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "roniemartinez";
> +    repo = pname;
> +    rev = "${version}";

```suggestion
    rev = version;
```
