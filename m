From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pythonix: 0.1.6 -> 0.1.7, fix python module
Date: Sun, 03 Jan 2021 08:35:02 +0000
Message-ID: <108259.rc550974757@nixpkgs.nixlore.dev>
In-Reply-To: <108259.patch.f3074391a113@nixpkgs.nixlore.dev>
References: <108259@nixpkgs.nixlore.dev> <108259.patch.f3074391a113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108259#discussion_r550974757
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6007,7 +6007,10 @@ in {
>  
>    pythonIRClib = callPackage ../development/python-modules/pythonirclib { };
>  
> -  pythonix = callPackage ../development/python-modules/pythonix { inherit (pkgs) meson pkgconfig; };
> +  pythonix = callPackage ../development/python-modules/pythonix {
> +    inherit (pkgs) pkgconfig;

```suggestion
    inherit (pkgs) pkg-config;
```
