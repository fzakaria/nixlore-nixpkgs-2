From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klavaro: 3.08 -> 3.10
Date: Wed, 03 Jun 2020 07:37:19 +0000
Message-ID: <89352.rc434367776@nixpkgs.nixlore.dev>
In-Reply-To: <89352.rc433851791@nixpkgs.nixlore.dev>
References: <89352@nixpkgs.nixlore.dev> <89352.rc433851791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89352#discussion_r434367776
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/klavaro/default.nix b/pkgs/games/klavaro/default.nix
> @@ -1,12 +1,12 @@
> -{ stdenv, fetchurl, makeWrapper, pkgconfig, intltool, curl, gtk3 }:
> +{ stdenv, fetchurl, makeWrapper, pkgconfig, intltool, curl, file, gtk3 }:

Just for the record, I don't think we should ask contributors to perform those kind of nitpicks. We have tooling which automates that (e.g. `nixpkgs-fmt`) and I really don't think that a human should care about that kind of details during a review.
