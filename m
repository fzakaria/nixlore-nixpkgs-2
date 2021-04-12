From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openimagedenoise: 1.2.2 -> 1.3.0
Date: Mon, 12 Apr 2021 01:17:28 +0000
Message-ID: <118419.rc611277178@nixpkgs.nixlore.dev>
In-Reply-To: <118419.patch.0e31f60cad79@nixpkgs.nixlore.dev>
References: <118419@nixpkgs.nixlore.dev> <118419.patch.0e31f60cad79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118419#discussion_r611277178
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6346,7 +6346,9 @@ in
>  
>    lzip = callPackage ../tools/compression/lzip { };
>  
> -  luxcorerender = callPackage ../tools/graphics/luxcorerender { };
> +  luxcorerender = callPackage ../tools/graphics/luxcorerender {

```suggestion
  luxcorerender = callPackage ../tools/graphics/luxcorerender {
```
