From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libcoro: init version 0.6
Date: Tue, 25 Oct 2022 17:25:13 +0000
Message-ID: <194669.rc1004759955@nixpkgs.nixlore.dev>
In-Reply-To: <194669.patch.2468e64430d0@nixpkgs.nixlore.dev>
References: <194669@nixpkgs.nixlore.dev> <194669.patch.2468e64430d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194669#discussion_r1004759955
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20963,6 +20963,8 @@ with pkgs;
>  
>    libzip = callPackage ../development/libraries/libzip { };
>  
> +  libcoro = callPackage ../development/libraries/libcoro { };

```suggestion
  libcoro = callPackage ../development/libraries/libcoro {
    stdenv = gcc11Stdenv;
  };
```
