From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.radian: 0.6.4 -> 0.6.5
Date: Tue, 18 Apr 2023 14:51:50 +0000
Message-ID: <226823.rc1170159665@nixpkgs.nixlore.dev>
In-Reply-To: <226823.patch.79788c71816f@nixpkgs.nixlore.dev>
References: <226823@nixpkgs.nixlore.dev> <226823.patch.79788c71816f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226823#discussion_r1170159665
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/radian/default.nix b/pkgs/development/python-modules/radian/default.nix
> @@ -18,13 +18,13 @@
> [...]
> +  version = "0.6.5";
>  
>    src = fetchFromGitHub {
>      owner = "randy3k";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "QEHVdyVgsZxvs+d+xeeJqwx531+6e0uPi1J3t+hJ0d0=";
> +    sha256 = "iuD4EkGZ1GwNxR8Gpg9ANe3lMHJYZ/Q/RyuN6vZZWME=";

```suggestion
    hash = "sha256-iuD4EkGZ1GwNxR8Gpg9ANe3lMHJYZ/Q/RyuN6vZZWME=";
```
sri hashes should retain their prefixes
