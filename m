From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.yapf: 0.30.0 -> 0.31.0
Date: Tue, 16 Mar 2021 22:32:17 +0000
Message-ID: <116523.rc595585590@nixpkgs.nixlore.dev>
In-Reply-To: <116523.patch.dfc5a87d5be1@nixpkgs.nixlore.dev>
References: <116523@nixpkgs.nixlore.dev> <116523.patch.dfc5a87d5be1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116523#discussion_r595585590
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yapf/default.nix b/pkgs/development/python-modules/yapf/default.nix
> @@ -1,19 +1,56 @@
> [...]
> +      throughout the project and there's no point arguing about style in every
> +      code review.
> +
> +      The ultimate goal is that the code YAPF produces is as good as the code
> +      that a programmer would write if they were following the style guide. It
> +      takes away some of the drudgery of maintaining your code.
> +    '';
> +    license = licenses.asl20;

```suggestion
    license     = licenses.asl20;
```
