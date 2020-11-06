From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] libraw: 0.20.0 -> 0.20.2
Date: Fri, 06 Nov 2020 04:48:08 +0000
Message-ID: <102988.rc518521286@nixpkgs.nixlore.dev>
In-Reply-To: <102988.patch.2dfbda76dee0@nixpkgs.nixlore.dev>
References: <102988@nixpkgs.nixlore.dev> <102988.patch.2dfbda76dee0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102988#discussion_r518521286
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libraw/default.nix b/pkgs/development/libraries/libraw/default.nix
> @@ -1,25 +1,29 @@
> [...]
> +
> +  meta = with stdenv.lib; {
>      description = "Library for reading RAW files obtained from digital photo cameras (CRW/CR2, NEF, RAF, DNG, and others)";
>      homepage = "https://www.libraw.org/";
> -    license = stdenv.lib.licenses.gpl2Plus;
> -    platforms = stdenv.lib.platforms.unix;
> +    license = licenses.gpl2Plus;
> +    platforms = platforms.unix;

maintainers is missing here.
