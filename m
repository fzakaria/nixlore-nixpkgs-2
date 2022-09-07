From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libftdi: fix cross compilation
Date: Wed, 07 Sep 2022 22:31:36 +0000
Message-ID: <190200.rc965351907@nixpkgs.nixlore.dev>
In-Reply-To: <190200.patch.bc64b4d7889e@nixpkgs.nixlore.dev>
References: <190200@nixpkgs.nixlore.dev> <190200.patch.bc64b4d7889e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190200#discussion_r965351907
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libftdi/1.x.nix b/pkgs/development/libraries/libftdi/1.x.nix
> @@ -29,20 +30,23 @@ stdenv.mkDerivation rec {
>      sha256 = "0vipg3y0kbbzjhxky6hfyxy42mpqhvwn1r010zr5givcfp8ghq26";
>    };
>  
> +  strictDepts = true;

Typo.
```suggestion
  strictDeps = true;
```
