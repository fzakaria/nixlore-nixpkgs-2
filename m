From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.sphinxHook: Add support for multiple builders
Date: Tue, 23 Aug 2022 21:58:33 +0000
Message-ID: <188032.rc953143087@nixpkgs.nixlore.dev>
In-Reply-To: <188032.patch.19f4e14dcff3@nixpkgs.nixlore.dev>
References: <188032@nixpkgs.nixlore.dev> <188032.patch.19f4e14dcff3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188032#discussion_r953143087
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/sphinx-hook.sh b/pkgs/development/interpreters/python/hooks/sphinx-hook.sh
> @@ -1,20 +1,14 @@
> [...]
> +
> +declare -a __sphinxBuilders
>  
>  buildSphinxPhase() {
> -    local __sphinxRoot="" o
> +    echo "Executing buildSphinxPhase"
>  
> +    local __sphinxRoot="" o

```suggestion
    local __sphinxRoot=""
```
