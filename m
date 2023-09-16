From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ratarmount: init at 0.14.0
Date: Sat, 16 Sep 2023 20:03:13 +0000
Message-ID: <253711.rc1328003906@nixpkgs.nixlore.dev>
In-Reply-To: <253711.patch.5e6a8a643be8@nixpkgs.nixlore.dev>
References: <253711@nixpkgs.nixlore.dev> <253711.patch.5e6a8a643be8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253711#discussion_r1328003906
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5176,6 +5176,12 @@ self: super: with self; {
>  
>    incremental = callPackage ../development/python-modules/incremental { };
>  
> +  indexed_bzip2 = callPackage ../development/python-modules/indexed_bzip2 { };
> +
> +  indexed_gzip = callPackage ../development/python-modules/indexed_gzip { inherit (pkgs) zlib; };
> +
> +  indexed_zstd = callPackage ../development/python-modules/indexed_zstd { inherit (pkgs) zstd; };

```suggestion
  indexed-zstd = callPackage ../development/python-modules/indexed-zstd { inherit (pkgs) zstd; };
```
