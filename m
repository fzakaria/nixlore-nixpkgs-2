From: "messemar" <messemar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] incremental builds: add derivation override functions
Date: Thu, 07 Apr 2022 12:51:09 +0000
Message-ID: <167670.rc845096720@nixpkgs.nixlore.dev>
In-Reply-To: <167670.rc845081995@nixpkgs.nixlore.dev>
References: <167670@nixpkgs.nixlore.dev> <167670.rc845081995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167670#discussion_r845096720
X-GitHub-Login: messemar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-incremental.nix b/pkgs/build-support/build-incremental.nix
> @@ -0,0 +1,37 @@
> +{ pkgs }:
> +rec {
> +  /* Prepare a derivation for local builds.
> +    *
> +    * This function adds an additional outout for a derivation,

fixed
