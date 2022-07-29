From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/logiops: init
Date: Fri, 29 Jul 2022 17:32:21 +0000
Message-ID: <167388.rc933484012@nixpkgs.nixlore.dev>
In-Reply-To: <167388.patch.46d9cbe3b9b8@nixpkgs.nixlore.dev>
References: <167388@nixpkgs.nixlore.dev> <167388.patch.46d9cbe3b9b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167388#discussion_r933484012
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/logiops/default.nix b/pkgs/misc/drivers/logiops/default.nix
> @@ -13,9 +13,14 @@ stdenv.mkDerivation rec {
>  
>    PKG_CONFIG_SYSTEMD_SYSTEMDSYSTEMUNITDIR = "${placeholder "out"}/lib/systemd/system";
>  
> -  nativeBuildInputs = [ cmake pkg-config ];
> +  nativeBuildInputs = [ cmake pkg-config gnused ];

```suggestion
  nativeBuildInputs = [ cmake pkg-config ];
```
part of stdenv
