From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zydis: split zycore into separate derivation
Date: Fri, 20 Jan 2023 17:19:59 +0000
Message-ID: <211791.rc1082858454@nixpkgs.nixlore.dev>
In-Reply-To: <211791.patch.08fc58fc6008@nixpkgs.nixlore.dev>
References: <211791@nixpkgs.nixlore.dev> <211791.patch.08fc58fc6008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211791#discussion_r1082858454
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zydis/default.nix b/pkgs/development/libraries/zydis/default.nix
> @@ -2,8 +2,31 @@
>  , stdenv
>  , fetchFromGitHub
>  , cmake
> +, python3
>  }:
>  
> +let
> +  zycore = stdenv.mkDerivation rec {

It can be put in its own file.
