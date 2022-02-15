From: "cheriimoya" <cheriimoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lv2: reduce closure
Date: Tue, 15 Feb 2022 11:15:27 +0000
Message-ID: <159875.rc806720875@nixpkgs.nixlore.dev>
In-Reply-To: <159875.rc806197771@nixpkgs.nixlore.dev>
References: <159875@nixpkgs.nixlore.dev> <159875.rc806197771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159875#discussion_r806720875
X-GitHub-Login: cheriimoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/audio/lv2/default.nix b/pkgs/development/libraries/audio/lv2/default.nix
> @@ -1,18 +1,32 @@
> -{ lib, stdenv, fetchurl, gtk2, libsndfile, pkg-config, python3, wafHook }:

> I think at this point it is preferable to drop `gtk2`.

Exactly what i thought when opening #151292
