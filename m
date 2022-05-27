From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulseview: hotfix build
Date: Fri, 27 May 2022 16:56:51 +0000
Message-ID: <174738.rc883787723@nixpkgs.nixlore.dev>
In-Reply-To: <174738.patch.8d5481d01c8a@nixpkgs.nixlore.dev>
References: <174738@nixpkgs.nixlore.dev> <174738.patch.8d5481d01c8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174738#discussion_r883787723
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29076,7 +29076,14 @@ with pkgs;
>  
>    pulseaudio-dlna = callPackage ../applications/audio/pulseaudio-dlna { };
>  
> -  pulseview = libsForQt514.callPackage ../applications/science/electronics/pulseview { };
> +  pulseview = libsForQt514.callPackage ../applications/science/electronics/pulseview {
> +    # use the same stdenv as libsForQt415 to fix build

```suggestion
    # use the same stdenv as libsForQt514 to fix build
```
