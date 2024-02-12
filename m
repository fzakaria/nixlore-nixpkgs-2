From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.trino-python-client: init at 0.322.0
Date: Mon, 12 Feb 2024 04:56:04 +0000
Message-ID: <226258.rc1485750148@nixpkgs.nixlore.dev>
In-Reply-To: <226258.patch.0e72f5fab962@nixpkgs.nixlore.dev>
References: <226258@nixpkgs.nixlore.dev> <226258.patch.0e72f5fab962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226258#discussion_r1485750148
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -11987,6 +11987,8 @@ self: super: with self; {
>  
>    trimesh = callPackage ../development/python-modules/trimesh { };
>  
> +  trino-python-client = callPackage ../development/python-modules/trino-python-client { };

On PyPI it's called `trino`.
```suggestion
  trino = callPackage ../development/python-modules/trino { };
```
