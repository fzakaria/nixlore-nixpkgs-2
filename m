From: "Lunarequest" <Lunarequest@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pridecat: init at unstable-2020-06-19
Date: Mon, 21 Feb 2022 11:21:15 +0000
Message-ID: <161140.rc811029309@nixpkgs.nixlore.dev>
In-Reply-To: <161140.rc810741615@nixpkgs.nixlore.dev>
References: <161140@nixpkgs.nixlore.dev> <161140.rc810741615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161140#discussion_r811029309
X-GitHub-Login: Lunarequest
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pridecat/default.nix b/pkgs/tools/misc/pridecat/default.nix
> @@ -0,0 +1,22 @@
> +{ lib, stdenv, fetchgit }:
> +
> +let commit = "92396b11459e7a4b5e8ff511e99d18d7a1589c96";

this was adapted from a local package that used commit as the version
