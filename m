From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.libusb1: 1.9.3 -> 2.0.1
Date: Sun, 17 Oct 2021 17:00:23 +0000
Message-ID: <142013.rc730445717@nixpkgs.nixlore.dev>
In-Reply-To: <142013.patch.cf8610c7b5e7@nixpkgs.nixlore.dev>
References: <142013@nixpkgs.nixlore.dev> <142013.patch.cf8610c7b5e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142013#discussion_r730445717
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libusb1/default.nix b/pkgs/development/python-modules/libusb1/default.nix
> @@ -2,15 +2,15 @@
> [...]
>    pname = "libusb1";
> -  version = "1.9.3";
> +  version = "2.0.1";
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "60e6ce37be064f6e51d02b25da44230ecc9c0b1fdb6f14568c71457d963c1749";
> +    sha256 = "0ikc7z7mdyr8pm0mk3ibab1hqrq4cpi9frmc3p94hsmbyzn85fnk";

Please use hex so this can be compared trivially with value published on PyPI
