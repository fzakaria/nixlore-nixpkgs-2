From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] python,pythonPackages: make aliases
Date: Sun, 16 Jan 2022 09:22:15 +0000
Message-ID: <154687.rc785412658@nixpkgs.nixlore.dev>
In-Reply-To: <154687.patch.d5cceedbd137@nixpkgs.nixlore.dev>
References: <154687@nixpkgs.nixlore.dev> <154687.patch.d5cceedbd137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154687#discussion_r785412658
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20189,9 +20184,7 @@ with pkgs;
>      stdenv = gcc6Stdenv;
>    });
>  
> -  v8 = callPackage ../development/libraries/v8 {
> -    inherit (python2Packages) python;
> -  };
> +  v8 = callPackage ../development/libraries/v8 { };

rebase needed because of https://github.com/NixOS/nixpkgs/pull/154007
