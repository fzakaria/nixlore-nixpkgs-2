From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wireshark: 3.6.5 -> 4.0.1
Date: Fri, 04 Nov 2022 00:36:45 +0000
Message-ID: <198120.rc1013510048@nixpkgs.nixlore.dev>
In-Reply-To: <198120.patch.735ab1984b84@nixpkgs.nixlore.dev>
References: <198120@nixpkgs.nixlore.dev> <198120.patch.735ab1984b84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198120#discussion_r1013510048
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sniffers/wireshark/default.nix b/pkgs/applications/networking/sniffers/wireshark/default.nix
> @@ -44,7 +44,7 @@ in stdenv.mkDerivation {
>    depsBuildBuild = [ buildPackages.stdenv.cc ];
>  
>    buildInputs = [
> -    gettext pcre libpcap lua5 libssh nghttp2 openssl libgcrypt
> +    gettext pcre pcre2 libpcap lua5 libssh nghttp2 openssl libgcrypt

Seems like pcre is not required anymore.
