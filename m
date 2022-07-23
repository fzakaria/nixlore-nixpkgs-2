From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.reorder-python-imports: 3.1.0 -> 3.8.1, python3Packages.classify-imports: init at 4.1.0
Date: Sat, 23 Jul 2022 19:12:10 +0000
Message-ID: <180009.rc928155734@nixpkgs.nixlore.dev>
In-Reply-To: <180009.patch.8ccaffe21a33@nixpkgs.nixlore.dev>
References: <180009@nixpkgs.nixlore.dev> <180009.patch.8ccaffe21a33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180009#discussion_r928155734
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/reorder-python-imports/default.nix b/pkgs/development/python-modules/reorder-python-imports/default.nix
> @@ -4,21 +4,25 @@
> [...]
> +    hash = "sha256-CLC9dfNSYqEBZB2fP34jpA/4cxm0HZzjo/e7Yn8XPFc=";
>    };
>  
> -  propagatedBuildInputs = [ aspy-refactor-imports ];
> +  propagatedBuildInputs = [
> +    aspy-refactor-imports
> +    classify-imports
> +     ];

```suggestion
  ];
```
