From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibm-sw-tpm2: backport openssl-3.1 support
Date: Sat, 14 Oct 2023 12:37:44 +0000
Message-ID: <261034.rc1359371665@nixpkgs.nixlore.dev>
In-Reply-To: <261034.rc1359348507@nixpkgs.nixlore.dev>
References: <261034@nixpkgs.nixlore.dev> <261034.rc1359348507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261034#discussion_r1359371665
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ibm-sw-tpm2/default.nix b/pkgs/tools/security/ibm-sw-tpm2/default.nix
> @@ -9,6 +9,12 @@ stdenv.mkDerivation rec {
>      hash = "sha256-PLZC+HGheyPVCwRuX5X0ScIodBX8HnrrS9u4kg28s48=";
>    };
>  
> +  patches = [
> +    # Backport openssl-3.1 gtom development branch.

Sounds good. Updated the PR.
