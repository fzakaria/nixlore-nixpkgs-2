From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] super-productivity: 7.6.0 -> 7.9.1
Date: Wed, 01 Dec 2021 17:08:27 +0000
Message-ID: <148162.rc760390268@nixpkgs.nixlore.dev>
In-Reply-To: <148162.patch.d703fdc619ed@nixpkgs.nixlore.dev>
References: <148162@nixpkgs.nixlore.dev> <148162.patch.d703fdc619ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148162#discussion_r760390268
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/super-productivity/default.nix b/pkgs/applications/office/super-productivity/default.nix
> @@ -1,15 +1,15 @@
> -{ stdenv , lib , fetchurl , appimageTools , makeWrapper , electron_11 }:
> +{ stdenv , lib , fetchurl , appimageTools , makeWrapper , electron_12 }:
>  
>  let
> -  electron = electron_11;
> +  electron = electron_12;

Would be better to move it to top level:
```
  super-productivity = callPackage ../applications/office/super-productivity {
    electron = electron_12;
  };

```
