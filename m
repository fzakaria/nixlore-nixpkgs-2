From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] x11: Source startup files for various shells
Date: Fri, 26 Aug 2022 08:34:48 +0000
Message-ID: <187620.rc955800077@nixpkgs.nixlore.dev>
In-Reply-To: <187620.rc955418823@nixpkgs.nixlore.dev>
References: <187620@nixpkgs.nixlore.dev> <187620.rc955418823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187620#discussion_r955800077
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/sddm.nix b/nixos/tests/sddm.nix
> @@ -65,5 +66,99 @@ let
> [...]
> +  in
> +    lib.recursiveUpdate profileTestBase profileTest;
> +
> +  allTests = tests // profileTests;
>  in
> -  lib.mapAttrs (lib.const makeTest) tests
> +  lib.mapAttrs (lib.const makeTest) allTests
> +

Will remove
