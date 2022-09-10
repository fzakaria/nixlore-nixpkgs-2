From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mold: 1.4.0 -> 1.4.2
Date: Sat, 10 Sep 2022 21:47:49 +0000
Message-ID: <189712.rc967706544@nixpkgs.nixlore.dev>
In-Reply-To: <189712.patch.e5244901b958@nixpkgs.nixlore.dev>
References: <189712@nixpkgs.nixlore.dev> <189712.patch.e5244901b958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189712#discussion_r967706544
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mold/default.nix b/pkgs/development/tools/mold/default.nix
> @@ -1,48 +1,54 @@
> [...]
> +    ++ lib.optionals (!stdenv.isDarwin) [ mimalloc ];
>  
> -  passthru = {
> -    updateScript = nix-update-script {
> -      attrPath = pname;
> -    };
> -  };
> +  postPatch =''

```suggestion
  postPatch = ''
```
