From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proj: add package tests
Date: Fri, 16 Dec 2022 19:00:18 +0000
Message-ID: <205770.rc1051067057@nixpkgs.nixlore.dev>
In-Reply-To: <205770.patch.44daadff5052@nixpkgs.nixlore.dev>
References: <205770@nixpkgs.nixlore.dev> <205770.patch.44daadff5052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205770#discussion_r1051067057
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/proj/default.nix b/pkgs/development/libraries/proj/default.nix
> @@ -13,7 +14,7 @@
>  , python3
>  }:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: rec {

You don't need `rec` here. All attributes accessable via `finalAttrs`.
