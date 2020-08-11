From: "guillaumecherel" <guillaumecherel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mblaze: fix mcom to use file utility.
Date: Tue, 11 Aug 2020 08:20:51 +0000
Message-ID: <94881.rc468408386@nixpkgs.nixlore.dev>
In-Reply-To: <94881.rc468254524@nixpkgs.nixlore.dev>
References: <94881@nixpkgs.nixlore.dev> <94881.rc468254524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94881#discussion_r468408386
X-GitHub-Login: guillaumecherel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/mblaze/default.nix b/pkgs/applications/networking/mailreaders/mblaze/default.nix
> @@ -1,11 +1,14 @@
> -{ stdenv, lib, fetchFromGitHub, fetchpatch, libiconv, ruby ? null }:
> +{ coreutils, fetchFromGitHub, fetchpatch, file, gawk, gnugrep, gnused, less,
> +  lib, libiconv, makeWrapper, nano, stdenv, ruby ? null}:

Thanks for your review. I'll be away for a week and will get back on this then.
