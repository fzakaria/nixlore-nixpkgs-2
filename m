From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libressl: 3.5.3 -> 3.6.0
Date: Thu, 06 Oct 2022 20:13:20 +0000
Message-ID: <194800.rc989444076@nixpkgs.nixlore.dev>
In-Reply-To: <194800.patch.3a690e983306@nixpkgs.nixlore.dev>
References: <194800@nixpkgs.nixlore.dev> <194800.patch.3a690e983306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194800#discussion_r989444076
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21231,9 +21231,10 @@ with pkgs;
> [...]
>    inherit (callPackages ../development/libraries/libressl { })
>      libressl_3_4
> -    libressl_3_5;
> +    libressl_3_5
> +    libressl_3_6;
>  
> -  libressl = libressl_3_5;
> +  libressl = libressl_3_6;

Not sure about this, because the release notes say:

> This is a development release for the 3.6.x branch, and we appreciate additional testing
and feedback before the final release coming soon with OpenBSD 7.2.

Maybe it’s best to keep the default at 3.5 until the first stable release in 3.6.
