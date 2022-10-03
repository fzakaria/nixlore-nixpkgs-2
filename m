From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] manticoresearch: init at 5.0.3
Date: Mon, 03 Oct 2022 19:19:54 +0000
Message-ID: <186112.rc986139986@nixpkgs.nixlore.dev>
In-Reply-To: <186112.rc962306008@nixpkgs.nixlore.dev>
References: <186112@nixpkgs.nixlore.dev> <186112.rc962306008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186112#discussion_r986139986
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/manticoresearch/default.nix b/pkgs/servers/search/manticoresearch/default.nix
> @@ -0,0 +1,78 @@
> +{ stdenv, fetchFromGitHub, fetchurl, lib, platforms,
> +  mariadb, mariadb-connector-c,
> +  boost, cmake, bison, flex, }:

The contributing guide has a section about formatting.
