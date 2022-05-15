From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.deal: init at 4.23.3
Date: Sun, 15 May 2022 12:20:54 +0000
Message-ID: <173141.rc873161099@nixpkgs.nixlore.dev>
In-Reply-To: <173141.patch.e763e37b49ab@nixpkgs.nixlore.dev>
References: <173141@nixpkgs.nixlore.dev> <173141.patch.e763e37b49ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173141#discussion_r873161099
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deal-solver/default.nix b/pkgs/development/python-modules/deal-solver/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +    "tests/test_stdlib/test_re.py"
> +  ];
> +
> +  pythonImportsCheck = ["deal_solver"];
> +
> +
> +  meta = with lib; {
> +    description = "z3-powered solver (theorem prover) for deal";

```suggestion
    description = "Z3-powered solver (theorem prover) for deal";
```
