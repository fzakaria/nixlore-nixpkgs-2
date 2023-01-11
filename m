From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.afdko: 3.9.0 -> 3.9.2
Date: Wed, 11 Jan 2023 16:53:21 +0000
Message-ID: <210181.rc1067232432@nixpkgs.nixlore.dev>
In-Reply-To: <210181.patch.eb9c93b9bd7b@nixpkgs.nixlore.dev>
References: <210181@nixpkgs.nixlore.dev> <210181.patch.eb9c93b9bd7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210181#discussion_r1067232432
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/afdko/default.nix b/pkgs/development/python-modules/afdko/default.nix
> @@ -14,13 +33,13 @@
> [...]
> +  version = "3.9.2";
>  
>    disabled = pythonOlder "3.7";
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "1fjsaz6bp028fbmry6fzfcih78mdzycqmky1wsz5y0bg4kfk4shh";
> +    sha256 = "sha256-3JEnQbS4CtZEqAb+/ngqkO+nv9SZ0Zi8sPJLyW+tQ9w=";

```suggestion
    hash = "sha256-3JEnQbS4CtZEqAb+/ngqkO+nv9SZ0Zi8sPJLyW+tQ9w=";
```
