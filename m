From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dhallPackages.buildDhallUrl: add function for easily building dhall remote imports
Date: Mon, 01 Nov 2021 04:40:58 +0000
Message-ID: <142825.rc739952814@nixpkgs.nixlore.dev>
In-Reply-To: <142825.rc739223034@nixpkgs.nixlore.dev>
References: <142825@nixpkgs.nixlore.dev> <142825.rc739223034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142825#discussion_r739952814
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
> @@ -55,4 +55,6 @@ with pkgs;
>    trivial-overriding = callPackage ../build-support/trivial-builders/test-overriding.nix {};
>  
>    writers = callPackage ../build-support/writers/test.nix {};
> +
> +  dhall = callPackage ./dhall { };

This file isn't actually sorted alphabetically.  Although that would probably make for a good future PR.
