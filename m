From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/64] qt4: remove
Date: Thu, 23 Jun 2022 14:51:01 +0000
Message-ID: <174634.rc905119621@nixpkgs.nixlore.dev>
In-Reply-To: <174634.patch.32e055ac0d27@nixpkgs.nixlore.dev>
References: <174634@nixpkgs.nixlore.dev> <174634.patch.32e055ac0d27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174634#discussion_r905119621
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/animbar/default.nix b/pkgs/applications/graphics/animbar/default.nix
> @@ -1,39 +0,0 @@
> -{ stdenv, lib, fetchurl, cmake, qt4, file }:

We have a [Qt 5 patch](https://github.com/NixOS/nixpkgs/pull/44608#issuecomment-421875718) but upstream never responded so dropping it is probably fine.
