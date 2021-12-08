From: "cbrewster" <cbrewster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swift: Fix test failure during build
Date: Wed, 08 Dec 2021 17:15:29 +0000
Message-ID: <149407.rc765065492@nixpkgs.nixlore.dev>
In-Reply-To: <149407.rc764977900@nixpkgs.nixlore.dev>
References: <149407@nixpkgs.nixlore.dev> <149407.rc764977900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149407#discussion_r765065492
X-GitHub-Login: cbrewster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/default.nix b/pkgs/development/compilers/swift/default.nix
> @@ -340,7 +340,7 @@ stdenv.mkDerivation {
>      # TODO: consider using stress-tester and integration-test.
>  
>      # Match the wrapped version of Swift to be installed.
> -    export LIBRARY_PATH=${icu}/lib:${libgcc}/lib:${libuuid.out}/lib:$l
> +    export LIBRARY_PATH=${icu}/lib:${libgcc}/lib:${libuuid.lib}/lib:$l

Certainly! Done.
