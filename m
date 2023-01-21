From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.yaramod: init at 3.12.2
Date: Sat, 21 Jan 2023 18:09:43 +0000
Message-ID: <211504.rc1083318291@nixpkgs.nixlore.dev>
In-Reply-To: <211504.patch.c585e1ed0d86@nixpkgs.nixlore.dev>
References: <211504@nixpkgs.nixlore.dev> <211504.patch.c585e1ed0d86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211504#discussion_r1083318291
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yaramod/default.nix b/pkgs/development/python-modules/yaramod/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    "yaramod"
> +  ];
> +
> +  meta = with lib; {
> +    description = " Parsing of YARA rules into AST and building new rulesets in C++";
> +    homepage = "https://github.com/avast/yaramod";
> +    changelog = "https://github.com/avast/yaramod/blob/v${version}/CHANGELOG.md";
> +    license = with licenses; [ mit ];

```suggestion
    license = licenses.mit;
```
