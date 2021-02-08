From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.libpurecool: init at 0.6.4
Date: Mon, 08 Feb 2021 15:18:47 +0000
Message-ID: <112403.rc572129102@nixpkgs.nixlore.dev>
In-Reply-To: <112403.patch.0a9719675a78@nixpkgs.nixlore.dev>
References: <112403@nixpkgs.nixlore.dev> <112403.patch.0a9719675a78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112403#discussion_r572129102
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -3660,6 +3660,8 @@ in {
>      inherit python;
>    })).py;
>  
> +  libpurecool= callPackage ../development/python-modules/libpurecool { };

```suggestion
  libpurecool = callPackage ../development/python-modules/libpurecool { };
```
