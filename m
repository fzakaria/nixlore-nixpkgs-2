From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.crytic-compile: 0.3.3 -> 0.3.4
Date: Wed, 09 Aug 2023 07:53:52 +0000
Message-ID: <247944.rc1288094439@nixpkgs.nixlore.dev>
In-Reply-To: <247944.patch.66a4e6956d49@nixpkgs.nixlore.dev>
References: <247944@nixpkgs.nixlore.dev> <247944.patch.66a4e6956d49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247944#discussion_r1288094439
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/crytic-compile/default.nix b/pkgs/development/python-modules/crytic-compile/default.nix
> @@ -19,7 +19,7 @@ buildPythonPackage rec {
>      owner = "crytic";
>      repo = "crytic-compile";
>      rev = "refs/tags/${version}";
> -    hash = "sha256-Nx3eKy/0BLg82o3qDHjxcHXtpX3KDdnBKYwCuTLWRUE=";
> +    hash = "sha256-b1mAiua+9twXRN6sETednmH24TzZAKOiIIxDSA4mrlc=";

Shouldn't it be this ?
```suggestion
    hash = "sha256-CeoACtgvMweDbIvYguK2Ca+iTBFONWcE2b0qUkBbQSU=";
```
