From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opam: 2.1.3 -> 2.1.4
Date: Mon, 09 Jan 2023 13:58:55 +0000
Message-ID: <208957.rc1064669503@nixpkgs.nixlore.dev>
In-Reply-To: <208957.rc1061805325@nixpkgs.nixlore.dev>
References: <208957@nixpkgs.nixlore.dev> <208957.rc1061805325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208957#discussion_r1064669503
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/opam/default.nix b/pkgs/development/tools/ocaml/opam/default.nix
> @@ -1,5 +1,5 @@
>  { stdenv, lib, fetchurl, makeWrapper, getconf,
> -  ocaml, unzip, ncurses, curl, bubblewrap
> +  ocaml, unzip, ncurses, curl, bubblewrap, Foundation

@Et7f3 There is an inheritance link [Foundation -> ApplicationServices -> CoreServices](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/darwin/apple-sdk-11.0/frameworks.nix), so we don't need to add CoreServices explicitly.
