From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] celestia: 1.6.1 -> 1.6.2.2
Date: Tue, 30 Mar 2021 07:50:15 +0000
Message-ID: <117999.rc603862704@nixpkgs.nixlore.dev>
In-Reply-To: <117999.patch.6f750a95d6f4@nixpkgs.nixlore.dev>
References: <117999@nixpkgs.nixlore.dev> <117999.patch.6f750a95d6f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117999#discussion_r603862704
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -28949,7 +28949,7 @@ in
>  
>    celestia = callPackage ../applications/science/astronomy/celestia {
>      autoreconfHook = buildPackages.autoreconfHook269;
> -    lua = lua5_1;
> +    lua = lua;

```suggestion
```
