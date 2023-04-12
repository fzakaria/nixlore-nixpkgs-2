From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lisp-modules.duckdb: init
Date: Wed, 12 Apr 2023 19:27:34 +0000
Message-ID: <225873.rc1164554281@nixpkgs.nixlore.dev>
In-Reply-To: <225873.patch.9063e1b268ed@nixpkgs.nixlore.dev>
References: <225873@nixpkgs.nixlore.dev> <225873.patch.9063e1b268ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225873#discussion_r1164554281
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lisp-modules/packages.nix b/pkgs/development/lisp-modules/packages.nix
> @@ -550,6 +550,35 @@ let
> [...]
> +      periods
> +      trivial-benchmark
> +      serapeum
> +      str
> +      uuid
> +    ];
> +    nativeLibs = with pkgs; [
> +      duckdb libffi

just a note for the future: tests still pass without `libffi` here, because `cffi-libffi` already depends on it
