From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uefitoolPackages.new-engine: A62 -> A71
Date: Sun, 04 May 2025 10:40:12 +0000
Message-ID: <240420.rc2072581642@nixpkgs.nixlore.dev>
In-Reply-To: <240420.patch.c570df851d69@nixpkgs.nixlore.dev>
References: <240420@nixpkgs.nixlore.dev> <240420.patch.c570df851d69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240420#discussion_r2072581642
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/uefitool/old-engine.nix b/pkgs/tools/system/uefitool/old-engine.nix
> @@ -14,19 +9,14 @@
> [...]
> -  };
>    pname = "uefitool";
> -  inherit version;
> +  version = "0.28.0";
>  
>    src = fetchFromGitHub {
> -    inherit sha256;
> +    sha256 = "1n2hd2dysi5bv2iyq40phh1jxc48gdwzs414vfbxvcharcwapnja";

```suggestion
    hash = "...";
```
this will still be a sha hash, but FOD hashes are supposed to be defined via `hash` now.
