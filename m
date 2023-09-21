From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python-updates - major updates - 2023-09-15 (python3: 3.10 -> 3.11)
Date: Thu, 21 Sep 2023 11:40:53 +0000
Message-ID: <251878.rc1332920004@nixpkgs.nixlore.dev>
In-Reply-To: <251878.patch.95b22a869b46@nixpkgs.nixlore.dev>
References: <251878@nixpkgs.nixlore.dev> <251878.patch.95b22a869b46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251878#discussion_r1332920004
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-prompt/default.nix b/pkgs/development/python-modules/sphinx-prompt/default.nix
> @@ -8,20 +8,19 @@
> [...]
>      rev = "refs/tags/${version}";
> -    hash = "sha256-jgPD5DBpcj+/FqCI+lkycyYqQHnE8DQLrGLmr5iYBqE=";
> +    hash = "sha256-/XxUSsW8Bowks7P+d6iTlklyMIfTb2otXva/VtRVAkM=";
>    };
>  
>    postPatch = ''
>      substituteInPlace pyproject.toml \
>        --replace '"poetry-plugin-tweak-dependencies-version", ' "" \

```suggestion
      --replace '"poetry-plugin-tweak-dependencies-version", ' ""
```
