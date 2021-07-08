From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] citra 2020-12-07 -> 2021-06-22
Date: Thu, 08 Jul 2021 10:20:22 +0000
Message-ID: <128541.rc666064497@nixpkgs.nixlore.dev>
In-Reply-To: <128541.patch.53de65b2a619@nixpkgs.nixlore.dev>
References: <128541@nixpkgs.nixlore.dev> <128541.patch.53de65b2a619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128541#discussion_r666064497
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/citra/default.nix b/pkgs/misc/emulators/citra/default.nix
> @@ -1,14 +1,16 @@
> [...]
> +{ mkDerivation, lib, fetchgit, cmake, SDL2, qtbase, qtmultimedia, boost, fetchFromGitHub  }:
>  
>  mkDerivation {
>    pname = "citra";
> -  version = "2020-12-07";
> +  version = "2021-07-01";
>  
>    # Submodules

```suggestion
```
