From: "jdelStrother" <jdelStrother@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] manticoresearch: init at 5.0.3
Date: Sun, 04 Sep 2022 15:59:45 +0000
Message-ID: <186112.rc962336073@nixpkgs.nixlore.dev>
In-Reply-To: <186112.rc962306008@nixpkgs.nixlore.dev>
References: <186112@nixpkgs.nixlore.dev> <186112.rc962306008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186112#discussion_r962336073
X-GitHub-Login: jdelStrother
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/manticoresearch/default.nix b/pkgs/servers/search/manticoresearch/default.nix
> @@ -0,0 +1,78 @@
> +{ stdenv, fetchFromGitHub, fetchurl, lib, platforms,
> +  mariadb, mariadb-connector-c,
> +  boost, cmake, bison, flex, }:

Thanks, updated. Is there a linter or formatting guide I should use for these sort of things?
