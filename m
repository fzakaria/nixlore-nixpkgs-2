From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.yapf: 0.30.0 -> 0.31.0
Date: Tue, 16 Mar 2021 22:31:12 +0000
Message-ID: <116523.rc595585166@nixpkgs.nixlore.dev>
In-Reply-To: <116523.patch.dfc5a87d5be1@nixpkgs.nixlore.dev>
References: <116523@nixpkgs.nixlore.dev> <116523.patch.dfc5a87d5be1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116523#discussion_r595585166
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yapf/default.nix b/pkgs/development/python-modules/yapf/default.nix
> @@ -1,19 +1,56 @@
> [...]
>    meta = with lib; {
> -    description = "A formatter for Python code.";
> -    homepage    = "https://github.com/google/yapf";
> -    license     = licenses.asl20;
> -    maintainers = with maintainers; [ siddharthist ];
> -  };
> +    homepage = "https://github.com/google/yapf";
> +    description = "Yet Another Python Formatter";

```suggestion
    description = "Yet Another Python Formatter";
    homepage    = "https://github.com/google/yapf";
```
We don't want to move around random stuff.
