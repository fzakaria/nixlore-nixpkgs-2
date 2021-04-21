From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python3.pkgs.scancode-toolkit: init at 21.3.31
Date: Wed, 21 Apr 2021 09:34:40 +0000
Message-ID: <120009.rc617360365@nixpkgs.nixlore.dev>
In-Reply-To: <120009.patch.cdc750d79733@nixpkgs.nixlore.dev>
References: <120009@nixpkgs.nixlore.dev> <120009.patch.cdc750d79733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120009#discussion_r617360365
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2285,6 +2291,24 @@ in {
>  
>    exrex = callPackage ../development/python-modules/exrex { };
>  
> +  extractcode = callPackage ../development/python-modules/extractcode { };
> +
> +  extractcode-7z = callPackage ../development/python-modules/extractcode/7z.nix {
> +    inherit (pkgs) p7zip;

There's no need to do this unless there is a `pythonPackages.p7zip`.
