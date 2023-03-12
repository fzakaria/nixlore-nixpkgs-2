From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add phpExtensions{ssh2,msgpack}
Date: Sun, 12 Mar 2023 19:11:29 +0000
Message-ID: <220814.rc1133308274@nixpkgs.nixlore.dev>
In-Reply-To: <220814.patch.a47d2b3dde11@nixpkgs.nixlore.dev>
References: <220814@nixpkgs.nixlore.dev> <220814.patch.a47d2b3dde11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220814#discussion_r1133308274
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/msgpack/default.nix b/pkgs/development/php-packages/msgpack/default.nix
> @@ -0,0 +1,18 @@
> +{ buildPecl, lib }:
> +
> +let
> +  version = "2.2.0RC2";

I don't think it's needed to have `version` in a `let` ... `in` statements.
