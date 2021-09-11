From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] atkmm, cairomm, glibmm, pangomm: bump and rename
Date: Sat, 11 Sep 2021 15:01:11 +0000
Message-ID: <136893.rc706623243@nixpkgs.nixlore.dev>
In-Reply-To: <136893.patch.5396e1d27a69@nixpkgs.nixlore.dev>
References: <136893@nixpkgs.nixlore.dev> <136893.patch.5396e1d27a69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136893#discussion_r706623243
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15983,14 +15983,16 @@ with pkgs;
> [...]
>    pixman = callPackage ../development/libraries/pixman { };
>  
>    cairo = callPackage ../development/libraries/cairo { };
>  
> -  cairomm = callPackage ../development/libraries/cairomm { };
> -
> +  cairomm = cairomm_1_0;
> +  cairomm_1_0 = callPackage ../development/libraries/cairomm/1.0.nix { };

```suggestion
  cairomm = callPackage ../development/libraries/cairomm/1.0.nix { };
```
