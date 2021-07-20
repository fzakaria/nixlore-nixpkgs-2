From: "kidonng" <kidonng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lsix: init at 1.7.4
Date: Tue, 20 Jul 2021 01:07:52 +0000
Message-ID: <130526.rc672735156@nixpkgs.nixlore.dev>
In-Reply-To: <130526.rc672551175@nixpkgs.nixlore.dev>
References: <130526@nixpkgs.nixlore.dev> <130526.rc672551175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130526#discussion_r672735156
X-GitHub-Login: kidonng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/lsix/default.nix b/pkgs/tools/graphics/lsix/default.nix
> @@ -0,0 +1,33 @@
> +{ lib, stdenv, fetchFromGitHub, makeWrapper, imagemagick }:

I see [neofetch](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/misc/neofetch/default.nix) uses `stdenvNoCC` but [any-nix-shell](https://github.com/NixOS/nixpkgs/blob/master/pkgs/shells/any-nix-shell/default.nix) uses `stdenv` so I was not sure whether one I should use. I thought it was whether there is a `Makefile` or not.
