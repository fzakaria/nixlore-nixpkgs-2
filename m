From: "auscyber" <auscyber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: add libstdc++.so.6 dep for tree-sitter
Date: Sat, 04 Dec 2021 12:23:15 +0000
Message-ID: <147658.rc762421093@nixpkgs.nixlore.dev>
In-Reply-To: <147658.rc762420795@nixpkgs.nixlore.dev>
References: <147658@nixpkgs.nixlore.dev> <147658.rc762420795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147658#discussion_r762421093
X-GitHub-Login: auscyber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/default.nix b/pkgs/applications/editors/neovim/default.nix
> @@ -1,12 +1,12 @@
> -{ lib, stdenv, fetchFromGitHub, cmake, gettext, msgpack, libtermkey, libiconv
> +{ lib, stdenv, fetchFromGitHub, cmake, gcc, gettext, msgpack, libtermkey, libiconv

nope not at all, ill get rid of that
