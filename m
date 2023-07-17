From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.paddle_bfloat: build from source
Date: Mon, 17 Jul 2023 03:45:23 +0000
Message-ID: <243898.rc1264814057@nixpkgs.nixlore.dev>
In-Reply-To: <243898.patch.e2b823a8fa9e@nixpkgs.nixlore.dev>
References: <243898@nixpkgs.nixlore.dev> <243898.patch.e2b823a8fa9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243898#discussion_r1264814057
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

```suggestion
  pname = "paddle-bfloat";
```
It is not directly related to this PR, but changing pname before adding more dependencies to nixpkgs is a good idea.
