From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] atkmm, cairomm, glibmm, pangomm: bump and rename
Date: Sat, 11 Sep 2021 15:01:22 +0000
Message-ID: <136893.rc706623268@nixpkgs.nixlore.dev>
In-Reply-To: <136893.patch.5396e1d27a69@nixpkgs.nixlore.dev>
References: <136893@nixpkgs.nixlore.dev> <136893.patch.5396e1d27a69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136893#discussion_r706623268
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16003,10 +16005,10 @@ with pkgs;
>      inherit (darwin.apple_sdk.frameworks) Carbon Cocoa;
>    };
>  
> -  pangomm = callPackage ../development/libraries/pangomm {
> +  pangomm = pangomm_1_4;
> +  pangomm_1_4 = callPackage ../development/libraries/pangomm/1.4.nix {

```suggestion
  pangomm = callPackage ../development/libraries/pangomm/1.4.nix {
```
