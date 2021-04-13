From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hostapd: nitpick, stabilize gh patch format using fetchpatch
Date: Tue, 13 Apr 2021 19:47:32 +0000
Message-ID: <119354.rc612730268@nixpkgs.nixlore.dev>
In-Reply-To: <119354.rc612695730@nixpkgs.nixlore.dev>
References: <119354@nixpkgs.nixlore.dev> <119354.rc612695730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119354#discussion_r612730268
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/hostapd/default.nix b/pkgs/os-specific/linux/hostapd/default.nix
> @@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
>    buildInputs = [ libnl openssl sqlite ];
>  
>    patches = [
> -    (fetchurl {
> +    (fetchpatch {

https://github.com/NixOS/nixpkgs/pull/119347 <= we merged that 1h ago, the hostapd hash is going to change anyways.
