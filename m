From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] proj: 6.3.1 -> 7.2.1 and related updates
Date: Sun, 11 Apr 2021 20:44:50 +0000
Message-ID: <119168.rc611243696@nixpkgs.nixlore.dev>
In-Reply-To: <119168.patch.140e41442f68@nixpkgs.nixlore.dev>
References: <119168@nixpkgs.nixlore.dev> <119168.patch.140e41442f68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119168#discussion_r611243696
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyproj/default.nix b/pkgs/development/python-modules/pyproj/default.nix
> @@ -1,22 +1,30 @@
> [...]
> +  disabled = pythonOlder "3.7";
>  
>    src = fetchFromGitHub {
>      owner = "pyproj4";
>      repo = "pyproj";
> -    rev = "v${version}rel";
> -    sha256 = "0fyggkbr3kp8mlq4c0r8sl5ah58bdg2mj4kzql9p3qyrkcdlgixh";
> +    rev = "${version}";

```suggestion
    rev = version;
```
