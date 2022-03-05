From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awesome-4-0: remove
Date: Sat, 05 Mar 2022 14:17:10 +0000
Message-ID: <162881.rc820108853@nixpkgs.nixlore.dev>
In-Reply-To: <162881.patch.ae75c14f83b2@nixpkgs.nixlore.dev>
References: <162881@nixpkgs.nixlore.dev> <162881.patch.ae75c14f83b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162881#discussion_r820108853
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24674,11 +24674,11 @@ with pkgs;
> [...]
>  
> -  awesome-4-0 = callPackage ../applications/window-managers/awesome {
> +  awesome_4_0 = callPackage ../applications/window-managers/awesome {
>      cairo = cairo.override { xcbSupport = true; };
>      inherit (texFunctions) fontsConf;
>    };
> -  awesome = awesome-4-0;
> +  awesome = awesome_4_0;

```suggestion
```
