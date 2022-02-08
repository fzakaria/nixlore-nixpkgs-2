From: "michaeladler" <michaeladler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sumneko-lua-language-server: 2.6.0 -> 2.6.4
Date: Tue, 08 Feb 2022 13:43:24 +0000
Message-ID: <156493.rc801643193@nixpkgs.nixlore.dev>
In-Reply-To: <156493.patch.41badc55c629@nixpkgs.nixlore.dev>
References: <156493@nixpkgs.nixlore.dev> <156493.patch.41badc55c629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156493#discussion_r801643193
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/sumneko-lua-language-server/default.nix b/pkgs/development/tools/sumneko-lua-language-server/default.nix
> @@ -4,13 +4,13 @@ let
>  in
>  stdenv.mkDerivation rec {
>    pname = "sumneko-lua-language-server";
> -  version = "2.6.0";
> +  version = "2.6.1";

Shouldn't this say `2.6.3`?
