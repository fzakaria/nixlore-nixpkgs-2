From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libressl_3_2: init at 3.2.5, libressl_3_1: 3.1.4 -> 3.1.5
Date: Wed, 28 Oct 2020 20:15:51 +0000
Message-ID: <101510.rc513732612@nixpkgs.nixlore.dev>
In-Reply-To: <101510.patch.59617f748e51@nixpkgs.nixlore.dev>
References: <101510@nixpkgs.nixlore.dev> <101510.patch.59617f748e51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101510#discussion_r513732612
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14793,11 +14793,11 @@ in
>  
>    inherit (callPackages ../development/libraries/libressl { })
>      libressl_3_0

LibreSSL 3.0 is now no longer supported, can you please remove it?

LibreSSL releases are supported for one year after the corresponding OpenBSD release, which was [6.6](https://www.openbsd.org/66.html) for LibreSSL 3.0, and OpenBSD 6.6 is now more than one year old.
