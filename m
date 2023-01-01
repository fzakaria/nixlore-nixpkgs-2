From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] django-scim2: init at 0.17.3
Date: Sun, 01 Jan 2023 12:54:01 +0000
Message-ID: <207947.rc1059748650@nixpkgs.nixlore.dev>
In-Reply-To: <207947.patch.4c24f62648ae@nixpkgs.nixlore.dev>
References: <207947@nixpkgs.nixlore.dev> <207947.patch.4c24f62648ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207947#discussion_r1059748650
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scim2-filter-parser/default.nix b/pkgs/development/python-modules/scim2-filter-parser/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  pythonImportsCheck = [
> +    "scim2_filter_parser"
> +  ];
> +
> +  checkInputs = [
> +    unittestCheckHook
> +  ];

Are the tests even in the pypi package you're pulling?

```
scim2-filter-parser> unittestCheckPhase
scim2-filter-parser> Executing unittestCheckPhase
scim2-filter-parser> 
scim2-filter-parser> ----------------------------------------------------------------------
scim2-filter-parser> Ran 0 tests in 0.000s
scim2-filter-parser> 
scim2-filter-parser> OK
scim2-filter-parser> Finished executing unittestCheckPhase
