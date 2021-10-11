From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yices: 2.6.1 -> 2.6.3
Date: Mon, 11 Oct 2021 19:20:37 +0000
Message-ID: <141241.rc726516402@nixpkgs.nixlore.dev>
In-Reply-To: <141241.patch.aa436d181fce@nixpkgs.nixlore.dev>
References: <141241@nixpkgs.nixlore.dev> <141241.patch.aa436d181fce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141241#discussion_r726516402
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/yices/default.nix b/pkgs/applications/science/logic/yices/default.nix
> @@ -1,18 +1,18 @@
> [...]
>      rev    = "Yices-${version}";
> -    sha256 = "04vf468spsh00jh7gj94cjnq8kjyfwy9l6r4z7l2pm0zgwkqgyhm";
> +    sha256 = "0a7xmsk0d6fn2lff1kcpcnmbm4yy1bjfhvlawbkcbkm3zf8rk2dx";
>    };
>  
>    nativeBuildInputs = [ autoreconfHook ];
> -  buildInputs       = [ gmp-static gperf libpoly ];
> +  buildInputs       = [ cudd gmp-static gperf libpoly ];

```suggestion
  buildInputs = [ cudd gmp-static gperf libpoly ];
```
