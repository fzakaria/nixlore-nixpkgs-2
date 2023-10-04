From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pid1: init at 0.1.2
Date: Wed, 04 Oct 2023 13:17:28 +0000
Message-ID: <258928.rc1345783108@nixpkgs.nixlore.dev>
In-Reply-To: <258928.r1657495723@nixpkgs.nixlore.dev>
References: <258928@nixpkgs.nixlore.dev> <258928.r1657495723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258928#discussion_r1345783108
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -39795,7 +39795,9 @@ with pkgs;
>  
>    picosat = callPackage ../applications/science/logic/picosat { };
>  
> -  libpoly = callPackage ../applications/science/logic/poly { };
> +  pid1 = callPackage ../applications/virtualization/pid1 {};
> +
> +  libpoly = callPackage ../applications/science/logic/poly {};

Use the new [`pkgs/by-name`](https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name) format so you don't have to edit this file
