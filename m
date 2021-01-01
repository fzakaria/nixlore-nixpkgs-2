From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] gnutls: fix build on darwin
Date: Fri, 01 Jan 2021 09:50:46 +0000
Message-ID: <108087.rc550752060@nixpkgs.nixlore.dev>
In-Reply-To: <108087.rc550748956@nixpkgs.nixlore.dev>
References: <108087@nixpkgs.nixlore.dev> <108087.rc550748956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108087#discussion_r550752060
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13352,6 +13352,7 @@ in
>    gnutls = callPackage ../development/libraries/gnutls/default.nix {
>      inherit (darwin.apple_sdk.frameworks) Security;
>      util-linux = util-linuxMinimal; # break the cyclic dependency
> +    autoconf = autoconf269;

made the treewide change in 136c0d01d25b030c0d103e989de2d5340904dc51
