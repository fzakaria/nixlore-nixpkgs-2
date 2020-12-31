From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] self: 4.5.0 -> 2017.1
Date: Thu, 31 Dec 2020 17:03:09 +0000
Message-ID: <108039.rc550561583@nixpkgs.nixlore.dev>
In-Reply-To: <108039.patch.07c276703a95@nixpkgs.nixlore.dev>
References: <108039@nixpkgs.nixlore.dev> <108039.patch.07c276703a95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108039#discussion_r550561583
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/self/default.nix b/pkgs/development/interpreters/self/default.nix
> @@ -1,6 +1,6 @@
> -{ fetchgit, stdenv, xorg, makeWrapper, ncurses, cmake }:
> +{ stdenv, fetchFromGitHub, xorg, makeWrapper, ncurses, cmake }:

```suggestion
{ stdenv, fetchFromGitHub, libX11, libXext, makeWrapper, ncurses, cmake }:
```
