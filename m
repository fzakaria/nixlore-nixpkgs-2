From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mininet: 2.3.0d6 -> 2.3.0
Date: Thu, 10 Jun 2021 19:00:51 +0000
Message-ID: <126470.rc649446871@nixpkgs.nixlore.dev>
In-Reply-To: <126470.patch.bceed2b6944f@nixpkgs.nixlore.dev>
References: <126470@nixpkgs.nixlore.dev> <126470.patch.bceed2b6944f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126470#discussion_r649446871
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -30084,7 +30084,7 @@ in
>  
>    scotch = callPackage ../applications/science/math/scotch { };
>  
> -  mininet = callPackage ../tools/virtualization/mininet { };
> +  mininet = callPackage ../tools/virtualization/mininet { python = python3; };

```suggestion
  mininet = callPackage ../tools/virtualization/mininet { };
```
