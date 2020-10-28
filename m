From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libressl_3_2: init at 3.2.5, libressl_3_1: 3.1.4 -> 3.1.5
Date: Wed, 28 Oct 2020 20:19:56 +0000
Message-ID: <101510.rc513734827@nixpkgs.nixlore.dev>
In-Reply-To: <101510.patch.59617f748e51@nixpkgs.nixlore.dev>
References: <101510@nixpkgs.nixlore.dev> <101510.patch.59617f748e51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101510#discussion_r513734827
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14793,11 +14793,11 @@ in
>  
>    inherit (callPackages ../development/libraries/libressl { })
>      libressl_3_0
> -    libressl_3_1;

LibreSSL 3.1 on the other hand, will be supported for one year after [the OpenBSD 6.7 release](https://www.openbsd.org/67.html), so it is still supported. In the past we’ve kept both of the supported versions, and then made `libressl` an alias for the latest one.

On the other hand, nothing is explicitly referencing 3.1 at this time, so we could also include only the latest one, I’m not sure if there is a policy on this?
