From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aacgain: 1.9.0 -> 2.0.0 | dgilman fork
Date: Thu, 22 Sep 2022 00:38:51 +0000
Message-ID: <191144.rc977085161@nixpkgs.nixlore.dev>
In-Reply-To: <191144.patch.b573215001b5@nixpkgs.nixlore.dev>
References: <191144@nixpkgs.nixlore.dev> <191144.patch.b573215001b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191144#discussion_r977085161
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/aacgain/default.nix b/pkgs/applications/audio/aacgain/default.nix
> @@ -1,56 +1,33 @@
> -{ lib, stdenv, fetchFromGitLab, fetchpatch }:
> +{ lib, pkgs, stdenv, fetchFromGitHub }:

Never ever use `pkgs`.
Each package should be explicitly listed.
