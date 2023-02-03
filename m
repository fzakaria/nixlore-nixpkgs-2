From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.evdi: 1.12.0 -> 2022-10-13
Date: Fri, 03 Feb 2023 01:05:22 +0000
Message-ID: <196198.rc1095245591@nixpkgs.nixlore.dev>
In-Reply-To: <196198.patch.f6779d2211c5@nixpkgs.nixlore.dev>
References: <196198@nixpkgs.nixlore.dev> <196198.patch.f6779d2211c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196198#discussion_r1095245591
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/evdi/default.nix b/pkgs/os-specific/linux/evdi/default.nix
> @@ -2,13 +2,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "evdi";
> -  version = "1.12.0";
> +  version = "2022-10-13";

```suggestion
  version = "unstable-2022-10-13";
```
