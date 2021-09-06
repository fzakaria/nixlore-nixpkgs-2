From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update SILE to 0.11.0, bump Lua Penlight and Cassowary
Date: Mon, 06 Sep 2021 09:05:01 +0000
Message-ID: <136453.rc702734211@nixpkgs.nixlore.dev>
In-Reply-To: <136453.rc702587252@nixpkgs.nixlore.dev>
References: <136453@nixpkgs.nixlore.dev> <136453.rc702587252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136453#discussion_r702734211
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/sile/default.nix b/pkgs/tools/typesetting/sile/default.nix
> @@ -71,6 +73,7 @@ stdenv.mkDerivation rec {
>    ];
>  
>    preConfigure = lib.optionalString stdenv.isDarwin ''
> +    sed -i -e 's|/usr/bin/env sh|${stdenv.shell}|' build-aux/*.sh

Sure, done.
