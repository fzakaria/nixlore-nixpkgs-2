From: "frontsideair" <frontsideair@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixpacks: init at 0.1.7
Date: Sat, 02 Jul 2022 18:07:26 +0000
Message-ID: <179932.rc912386906@nixpkgs.nixlore.dev>
In-Reply-To: <179932.patch.0fec9f66c6f0@nixpkgs.nixlore.dev>
References: <179932@nixpkgs.nixlore.dev> <179932.patch.0fec9f66c6f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179932#discussion_r912386906
X-GitHub-Login: frontsideair
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8058,6 +8058,8 @@ with pkgs;
>  
>    netsniff-ng = callPackage ../tools/networking/netsniff-ng { };
>  
> +  nixpacks = callPackge ../applications/virtualization/nixpacks { };

This seems to be a typo.
```suggestion
  nixpacks = callPackage ../applications/virtualization/nixpacks { };
```
