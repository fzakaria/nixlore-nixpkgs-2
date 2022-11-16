From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fwupd: 1.8.4 -> 1.8.7
Date: Wed, 16 Nov 2022 14:42:19 +0000
Message-ID: <201441.rc1024092646@nixpkgs.nixlore.dev>
In-Reply-To: <201441.patch.6accc8b7bf4e@nixpkgs.nixlore.dev>
References: <201441@nixpkgs.nixlore.dev> <201441.patch.6accc8b7bf4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201441#discussion_r1024092646
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/fwupd-efi/default.nix b/pkgs/os-specific/linux/firmware/fwupd-efi/default.nix
> @@ -14,9 +13,11 @@ stdenv.mkDerivation rec {
>    pname = "fwupd-efi";
>    version = "1.3";
>  
> -  src = fetchurl {
> -    url = "https://people.freedesktop.org/~hughsient/releases/${pname}-${version}.tar.xz";
> -    sha256 = "sha256-1Ys04TwhWYZ8ORJgr04kGO6/lI1I36sC6kcrVoP/r1k=";
> +  src = fetchFromGitHub {
> +    owner = "fwupd";

What is the point of switching to GitHub?
