From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.lark-parser: 0.8.8 -> 0.11.2
Date: Mon, 05 Apr 2021 13:11:19 +0000
Message-ID: <118353.rc607079840@nixpkgs.nixlore.dev>
In-Reply-To: <118353.patch.b33018e08a09@nixpkgs.nixlore.dev>
References: <118353@nixpkgs.nixlore.dev> <118353.patch.b33018e08a09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118353#discussion_r607079840
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lark-parser/default.nix b/pkgs/development/python-modules/lark-parser/default.nix
> @@ -1,28 +1,36 @@
> [...]
> +    sha256 = "1v1piaxpz4780km2z5i6sr9ygi9wpn09yyh999b3f4y0dcz20pbd";
>    };
>  
> -  # tests of Nearley support require js2py
> -  preCheck = ''
> -    rm -r tests/test_nearley
> -  '';
> +  propagatedBuildInputs =- [ regex ];

```suggestion
  propagatedBuildInputs = [ regex ];
```
