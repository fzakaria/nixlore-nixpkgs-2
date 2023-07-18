From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.paddle_bfloat: build from source
Date: Tue, 18 Jul 2023 02:29:08 +0000
Message-ID: <243898.rc1266107033@nixpkgs.nixlore.dev>
In-Reply-To: <243898.rc1264814057@nixpkgs.nixlore.dev>
References: <243898@nixpkgs.nixlore.dev> <243898.rc1264814057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243898#discussion_r1266107033
X-GitHub-Login: happysalada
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

Thanks for pointing that out, I didn't know!
I've changed the file name as well, let me know if I forgot anything.
