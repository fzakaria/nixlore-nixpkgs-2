From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pycec: init at 0.5.1
Date: Sun, 21 Feb 2021 11:24:05 +0000
Message-ID: <113842.rc579792136@nixpkgs.nixlore.dev>
In-Reply-To: <113842.rc579722310@nixpkgs.nixlore.dev>
References: <113842@nixpkgs.nixlore.dev> <113842.rc579722310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113842#discussion_r579792136
X-GitHub-Login: fabaff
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

I guess then that `libwebsockets` is out-dated.
