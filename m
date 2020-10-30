From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.anyio: disable all socket-related tests on darwin
Date: Fri, 30 Oct 2020 22:44:46 +0000
Message-ID: <102193.rc515413152@nixpkgs.nixlore.dev>
In-Reply-To: <102193.patch.b51bc901f1b5@nixpkgs.nixlore.dev>
References: <102193@nixpkgs.nixlore.dev> <102193.patch.b51bc901f1b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102193#discussion_r515413152
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/anyio/default.nix b/pkgs/development/python-modules/anyio/default.nix
> @@ -1,4 +1,5 @@
> -{ lib
> +{ stdenv
> +, lib

I am feeling a bit nit picky here but stdenv and lib are not really both required.
