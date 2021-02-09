From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minizinc, minizincide: 2.4.3 -> 2.5.3
Date: Tue, 09 Feb 2021 14:00:23 +0000
Message-ID: <112514.rc572906133@nixpkgs.nixlore.dev>
In-Reply-To: <112514.patch.9da3fd6a0974@nixpkgs.nixlore.dev>
References: <112514@nixpkgs.nixlore.dev> <112514.patch.9da3fd6a0974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112514#discussion_r572906133
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/minizinc/default.nix b/pkgs/development/tools/minizinc/default.nix
> @@ -12,28 +12,9 @@ stdenv.mkDerivation {
> [...]
> -    sha256 = "0mahf621zwwywimly5nd6j39j7qr48k5p7zwpfqnjq4wn010mbf8";
> +    sha256 = "1kc65sxkc64pr560qaaznc44jnlvq7pbpzwijad410lpcnna5byg";
>    };
>  
> -  patches = [
> -    # Fix build with newer Bison versions:
> -    # https://github.com/MiniZinc/libminizinc/issues/389
> -    (fetchpatch {

Please remove fetchpatch from inputs.
