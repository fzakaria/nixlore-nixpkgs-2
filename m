From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pycec: init at 0.5.1
Date: Sat, 20 Feb 2021 23:19:05 +0000
Message-ID: <113842.rc579722310@nixpkgs.nixlore.dev>
In-Reply-To: <113842@nixpkgs.nixlore.dev>
References: <113842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113842#discussion_r579722310
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libcec/default.nix b/pkgs/development/libraries/libcec/default.nix
> @@ -1,33 +1,64 @@
> [...]
>  
> -  # Fix dlopen path
> -  patchPhase = ''
> -    substituteInPlace include/cecloader.h --replace "libcec.so" "$out/lib/libcec.so"
> -  '';
> +in
> +rec {
> +  libcec_4 = generic {

Generics are usually split of into another file.
