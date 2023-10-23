From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixosTests.nixos-test-driver: init
Date: Mon, 23 Oct 2023 16:02:58 +0000
Message-ID: <157161.rc1368919540@nixpkgs.nixlore.dev>
In-Reply-To: <157161.rc982187411@nixpkgs.nixlore.dev>
References: <157161@nixpkgs.nixlore.dev> <157161.rc982187411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157161#discussion_r1368919540
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing-python.nix b/nixos/lib/testing-python.nix
> @@ -52,16 +52,17 @@ rec {
> [...]
>      , passthru ? {}
>      , interactive ? false
> +    , testDriverEdit ? _: x: x
>    }:
>      let
>        # Reifies and correctly wraps the python test driver for
>        # the respective qemu version and with or without ocr support
> -      testDriver = pkgs.callPackage ./test-driver {

I think this is wired up, let me know what do you think.
