From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.paddle_bfloat: build from source
Date: Mon, 17 Jul 2023 11:03:09 +0000
Message-ID: <243898.rc1265190467@nixpkgs.nixlore.dev>
In-Reply-To: <243898.rc1264814057@nixpkgs.nixlore.dev>
References: <243898@nixpkgs.nixlore.dev> <243898.rc1264814057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243898#discussion_r1265190467
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/paddle_bfloat/default.nix b/pkgs/development/python-modules/paddle_bfloat/default.nix
> @@ -4,34 +4,37 @@
>  , pythonOlder
>  , pythonAtLeast
>  , python
> +, numpy
>  }:
>  let
>    pname = "paddle_bfloat";

Yes, we must use `-`.
This is one of the rules specified by python.org and followed by nixpkgs.
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#contributing-contributing
