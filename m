From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpm2-tss: fix cross-compilation, enable strictDeps
Date: Sat, 18 Sep 2021 13:17:04 +0000
Message-ID: <138303.rc711589460@nixpkgs.nixlore.dev>
In-Reply-To: <138303.rc711585966@nixpkgs.nixlore.dev>
References: <138303@nixpkgs.nixlore.dev> <138303.rc711585966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138303#discussion_r711589460
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tpm2-tss/default.nix b/pkgs/development/libraries/tpm2-tss/default.nix
> @@ -24,13 +24,23 @@ stdenv.mkDerivation rec {
>    };
>  
>    nativeBuildInputs = [
> -    autoreconfHook autoconf-archive pkg-config doxygen perl
> +    autoreconfHook autoconf-archive pkg-config doxygen perl procps_pkg iproute2 ibm-sw-tpm2

Fixed as well :)
