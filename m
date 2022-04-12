From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/stdenv/linux: add powerpc64le bootstrap-files
Date: Tue, 12 Apr 2022 13:38:50 +0000
Message-ID: <168199.rc848449085@nixpkgs.nixlore.dev>
In-Reply-To: <168199.patch.9d46a1025a36@nixpkgs.nixlore.dev>
References: <168199@nixpkgs.nixlore.dev> <168199.patch.9d46a1025a36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168199#discussion_r848449085
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/bootstrap-files/powerpc64le.nix b/pkgs/stdenv/linux/bootstrap-files/powerpc64le.nix
> @@ -0,0 +1,25 @@
> [...]
> +# and then built:
> +#
> +#   /nix/store/n81pljbd8m0xgypm84krc2bnvqgjrfxx-stdenv-bootstrap-tools-powerpc64le-unknown-linux-gnu
> +#
> +{
> +  busybox = import <nix/fetchurl.nix> {
> +    url = "http://tarballs.nixos.org/stdenv-linux/powerpc64le/49a83445c28c4ffb8a1a90a1f68e6150ea48893b/busybox";
> +    sha256 = "sha256-UscnfGKOZAKLkPcRtwrbT5Uj8m3Kj9jhkKp9MUc1eCY=";

Shouldn't this have `sha256` hash `6bc05832180f5075f4458c32eb0a5e2b673f605884dce01822be474f4e0a63ee` which would be `sha256-a8BYMhgPUHX0RYwy6wpeK2c/YFiE3OAYIr5HT04KY+4=` in SRI representation?
