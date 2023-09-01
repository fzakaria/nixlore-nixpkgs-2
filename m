From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kikit and kicad package set
Date: Fri, 01 Sep 2023 19:46:53 +0000
Message-ID: <249464.rc1313447398@nixpkgs.nixlore.dev>
In-Reply-To: <249464.patch.d0bec347c4b2@nixpkgs.nixlore.dev>
References: <249464@nixpkgs.nixlore.dev> <249464.patch.d0bec347c4b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249464#discussion_r1313447398
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/base.nix b/pkgs/applications/science/electronics/kicad/base.nix
> @@ -69,6 +69,7 @@ stdenv.mkDerivation rec {
>    patches = [
>      # upstream issue 12941 (attempted to upstream, but appreciably unacceptable)
>      ./writable.patch
> +    ./runtime_stock_data_path.patch

please leave a breadcrumb comment indicating this is for KiKit

is there a sensible change that could be made to KiCad to make this patch unnecessary?
