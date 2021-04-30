From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gurobi: 8.1.0 -> 9.1.2
Date: Fri, 30 Apr 2021 12:55:14 +0000
Message-ID: <120525.rc623855017@nixpkgs.nixlore.dev>
In-Reply-To: <120525.patch.e76cb06a99d2@nixpkgs.nixlore.dev>
References: <120525@nixpkgs.nixlore.dev> <120525.patch.e76cb06a99d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120525#discussion_r623855017
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/gurobi/default.nix b/pkgs/applications/science/math/gurobi/default.nix
> @@ -1,35 +1,30 @@
> [...]
>  
>    installPhase = ''
>      mkdir -p $out/bin
>      cp bin/* $out/bin/
> -    rm $out/bin/gurobi.env
>      rm $out/bin/gurobi.sh
> -    rm $out/bin/python2.7
> +    rm $out/bin/python3.7

```suggestion
    rm $out/bin/python*
```
This should be more robust.
