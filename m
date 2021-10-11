From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yices: 2.6.1 -> 2.6.3
Date: Mon, 11 Oct 2021 19:41:14 +0000
Message-ID: <141241.rc726526480@nixpkgs.nixlore.dev>
In-Reply-To: <141241.patch.aa436d181fce@nixpkgs.nixlore.dev>
References: <141241@nixpkgs.nixlore.dev> <141241.patch.aa436d181fce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141241#discussion_r726526480
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/yices/default.nix b/pkgs/applications/science/logic/yices/default.nix
> @@ -1,18 +1,18 @@
> [...]
> +  version = "2.6.3";
>  
>    src = fetchFromGitHub {
>      owner  = "SRI-CSL";
>      repo   = "yices2";
>      rev    = "Yices-${version}";
> -    sha256 = "04vf468spsh00jh7gj94cjnq8kjyfwy9l6r4z7l2pm0zgwkqgyhm";
> +    sha256 = "0a7xmsk0d6fn2lff1kcpcnmbm4yy1bjfhvlawbkcbkm3zf8rk2dx";

```suggestion
    sha256 = "01fi818lbkwilfcf1dz2dpxkcc1kh8ls0sl5aynyx9pwfn2v03zl";
```
