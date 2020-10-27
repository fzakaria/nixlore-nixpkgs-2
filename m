From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ngt: 1.8.4 -> 1.12.3-alpha
Date: Tue, 27 Oct 2020 13:25:13 +0000
Message-ID: <101790.rc512687943@nixpkgs.nixlore.dev>
In-Reply-To: <101790.patch.4c2ad5254b85@nixpkgs.nixlore.dev>
References: <101790@nixpkgs.nixlore.dev> <101790.patch.4c2ad5254b85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101790#discussion_r512687943
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ngt/default.nix b/pkgs/development/libraries/ngt/default.nix
> @@ -1,20 +1,24 @@
> [...]
>  
>    enableParallelBuilding = true;
>  
>    meta = with stdenv.lib; {
>      homepage = "https://github.com/yahoojapan/NGT";
> -    description = "Nearest Neighbor Search with Neighborhood Graph and Tree for High-dimensional Data";
> +    description =
> +      "Nearest Neighbor Search with Neighborhood Graph and Tree for High-dimensional Data";

```suggestion
    description = "Nearest Neighbor Search with Neighborhood Graph and Tree for High-dimensional Data";
```
