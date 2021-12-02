From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipewire: make valgrind an optional dependency
Date: Thu, 02 Dec 2021 17:36:44 +0000
Message-ID: <147997.rc761323822@nixpkgs.nixlore.dev>
In-Reply-To: <147997.rc759404951@nixpkgs.nixlore.dev>
References: <147997@nixpkgs.nixlore.dev> <147997.rc759404951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147997#discussion_r761323822
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
> @@ -28,6 +27,8 @@
>  , makeFontsConf
>  , callPackage
>  , nixosTests
> +, withValgrind ? lib.meta.availableOn stdenv.hostPlatform valgrind
> +, valgrind ? null

Please do. Might as well take care of them all in one go so that is off the table and further attention can go where it is needed more.
