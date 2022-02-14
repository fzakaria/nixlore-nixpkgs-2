From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lv2: reduce closure
Date: Mon, 14 Feb 2022 21:01:13 +0000
Message-ID: <159875.rc806235440@nixpkgs.nixlore.dev>
In-Reply-To: <159875.rc806197771@nixpkgs.nixlore.dev>
References: <159875@nixpkgs.nixlore.dev> <159875.rc806197771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159875#discussion_r806235440
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/audio/lv2/default.nix b/pkgs/development/libraries/audio/lv2/default.nix
> @@ -1,18 +1,32 @@
> -{ lib, stdenv, fetchurl, gtk2, libsndfile, pkg-config, python3, wafHook }:

I'm not dropping it anymore.

Exclusion of gtk2 also makes generation of some extensions not possible.
