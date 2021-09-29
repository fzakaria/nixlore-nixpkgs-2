From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] python3Packages.tensorflow: 2.4.2 -> 2.6.0
Date: Wed, 29 Sep 2021 16:59:20 +0000
Message-ID: <137069.rc718715999@nixpkgs.nixlore.dev>
In-Reply-To: <137069.patch.87601a2eb31f@nixpkgs.nixlore.dev>
References: <137069@nixpkgs.nixlore.dev> <137069.patch.87601a2eb31f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137069#discussion_r718715999
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gast/common.nix b/pkgs/development/python-modules/gast/common.nix
> @@ -0,0 +1,28 @@
> [...]
> +    repo = "gast";
> +    rev = version;
> +  };
> +
> +  checkInputs = [ astunparse ];
> +
> +  meta = with lib; {
> +    description = "GAST provides a compatibility layer between the AST of various Python versions, as produced by ast.parse from the standard ast module.";

```suggestion
    description = "GAST provides a compatibility layer between the AST of various Python versions, as produced by ast.parse from the standard ast module";
```
