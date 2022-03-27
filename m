From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nominatim: init at 4.0.1
Date: Sun, 27 Mar 2022 12:17:42 +0000
Message-ID: <165183.rc835898741@nixpkgs.nixlore.dev>
In-Reply-To: <165183.rc835758974@nixpkgs.nixlore.dev>
References: <165183@nixpkgs.nixlore.dev> <165183.rc835758974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165183#discussion_r835898741
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nominatim/default.nix b/pkgs/servers/nominatim/default.nix
> @@ -0,0 +1,69 @@
> +{
> +  stdenv, lib, fetchFromGitHub, fetchurl,
> +  clang-tools, cmake, bzip2, zlib, expat, boost, git, pandoc, gzip,
> +  postgresql_12,
> +  python3, python3Packages, php

Applied in d7e9eb35e20efc5a56a564355e35ac4dbaf5f6d1
