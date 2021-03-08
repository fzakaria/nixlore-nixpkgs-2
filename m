From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile: 2.2.7 -> 3.0.5
Date: Mon, 08 Mar 2021 18:07:12 +0000
Message-ID: <115419.rc589637054@nixpkgs.nixlore.dev>
In-Reply-To: <115419.patch.2abcb3c25d1a@nixpkgs.nixlore.dev>
References: <115419@nixpkgs.nixlore.dev> <115419.patch.2abcb3c25d1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115419#discussion_r589637054
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/guile/setup-hook-3.0.sh b/pkgs/development/interpreters/guile/setup-hook-3.0.sh
> @@ -0,0 +1,23 @@
> [...]
> +    elif test -d "$1/share/guile/site"
> +    then
> +        export GUILE_LOAD_PATH="${GUILE_LOAD_PATH-}${GUILE_LOAD_PATH:+:}$1/share/guile/site"
> +        export GUILE_LOAD_COMPILED_PATH="${GUILE_LOAD_COMPILED_PATH-}${GUILE_LOAD_COMPILED_PATH:+:}$1/share/guile/site"
> +    fi
> +
> +    if test -d "$1/lib/guile/3.0/ccache"
> +    then

```suggestion
    if test -d "$1/lib/guile/3.0/ccache"; then
```
