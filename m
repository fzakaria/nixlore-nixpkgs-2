From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mblaze: fix mcom to use file utility.
Date: Sat, 08 Aug 2020 21:10:05 +0000
Message-ID: <94881.rc467504514@nixpkgs.nixlore.dev>
In-Reply-To: <94881.patch.1e777e5ef02c@nixpkgs.nixlore.dev>
References: <94881@nixpkgs.nixlore.dev> <94881.patch.1e777e5ef02c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94881#discussion_r467504514
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/mblaze/default.nix b/pkgs/applications/networking/mailreaders/mblaze/default.nix
> @@ -1,11 +1,13 @@
> -{ stdenv, lib, fetchFromGitHub, fetchpatch, libiconv, ruby ? null }:
> +{ stdenv, lib, fetchFromGitHub, fetchpatch, libiconv, ruby ? null, makeWrapper, coreutils, file, gawk, gnugrep, gnused }:

Maybe break this long line at 80 or something? And optional arguments (`ruby`) usually come last.
