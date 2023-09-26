From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mecab: add support for the UTF-8 charset + refactor
Date: Tue, 26 Sep 2023 19:43:57 +0000
Message-ID: <257480.rc1337699414@nixpkgs.nixlore.dev>
In-Reply-To: <257480.rc1337681627@nixpkgs.nixlore.dev>
References: <257480@nixpkgs.nixlore.dev> <257480.rc1337681627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257480#discussion_r1337699414
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/mecab/ipadic.nix b/pkgs/tools/text/mecab/ipadic.nix
> @@ -1,18 +1,19 @@
>  { stdenv, fetchurl, mecab-nodic }:
>  
> -stdenv.mkDerivation {

It's kinda ugly. Done.
