From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ifcfg: init at 0.23
Date: Wed, 19 Oct 2022 17:15:46 +0000
Message-ID: <164515.rc999740200@nixpkgs.nixlore.dev>
In-Reply-To: <164515.r1147992083@nixpkgs.nixlore.dev>
References: <164515@nixpkgs.nixlore.dev> <164515.r1147992083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164515#discussion_r999740200
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6680,6 +6680,8 @@ with pkgs;
>  
>    ifcopenshell = with python3Packages; toPythonApplication ifcopenshell;
>  
> +  ifcfg = with python3Packages; toPythonApplication ifcfg;
> +

```suggestion
```
`ifcfg` appears to provide a `ifcfg.cli` module that can be used from the command line, but doesn't provide any binaries (in `bin`), and I don't think it needs to be part of the top-level package set.
