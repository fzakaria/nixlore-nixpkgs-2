From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-appservice-irc 0.26.1 -> 0.30.0
Date: Tue, 07 Sep 2021 22:05:01 +0000
Message-ID: <137035.rc703885240@nixpkgs.nixlore.dev>
In-Reply-To: <137035.patch.468e55e6fb77@nixpkgs.nixlore.dev>
References: <137035@nixpkgs.nixlore.dev> <137035.patch.468e55e6fb77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137035#discussion_r703885240
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-synapse/matrix-appservice-irc/default.nix b/pkgs/servers/matrix-synapse/matrix-appservice-irc/default.nix
> @@ -1,16 +1,23 @@
> -{ pkgs, nodePackages, makeWrapper, nixosTests, nodejs, stdenv, lib, ... }:
> +{ pkgs, nodePackages, makeWrapper, nixosTests, nodejs, stdenv, lib, fetchFromGitHub, ... }:

We should drop the `...` here. It isn't required and not good practice. I know this isn't your fault but if we change it we can make a slight improvement.
