From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvpn3: 17_beta -> 18_beta
Date: Sun, 21 Aug 2022 17:42:52 +0000
Message-ID: <187736.rc950878799@nixpkgs.nixlore.dev>
In-Reply-To: <187736.patch.6e81e1b47345@nixpkgs.nixlore.dev>
References: <187736@nixpkgs.nixlore.dev> <187736.patch.6e81e1b47345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187736#discussion_r950878799
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openvpn3/default.nix b/pkgs/tools/networking/openvpn3/default.nix
> @@ -24,31 +24,22 @@ let
> [...]
>      rev = "v${version}";
> -    sha256 = "sha256-ITSnC105YNYFW1M2bOASFemPZAh+HETIzX2ofABWTho=";
> +    sha256 = "sha256-4TKRnHjEm6QRE2artAa0t1VC+0XPgz3VpCfQS8tnrFQ=";
>    };
>  
> -  patches = [
> -    # remove when v18_beta hits
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
