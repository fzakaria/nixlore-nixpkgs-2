From: "yl3dy" <yl3dy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc12, gfortran12, gnat12: init at 12.1.0
Date: Sat, 07 May 2022 12:09:30 +0000
Message-ID: <171830.rc867345293@nixpkgs.nixlore.dev>
In-Reply-To: <171830.patch.c34a8024bf5f@nixpkgs.nixlore.dev>
References: <171830@nixpkgs.nixlore.dev> <171830.patch.c34a8024bf5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171830#discussion_r867345293
X-GitHub-Login: yl3dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12510,6 +12510,7 @@ with pkgs;
>    gcc9Stdenv = overrideCC gccStdenv buildPackages.gcc9;
>    gcc10Stdenv = overrideCC gccStdenv buildPackages.gcc10;
>    gcc11Stdenv = overrideCC gccStdenv buildPackages.gcc11;
> +  gcc12Stdenv = overrideCC gccStdenv buildPackages.gcc11;

Isn't it a typo (`gcc11` instead of `gcc12`)?
