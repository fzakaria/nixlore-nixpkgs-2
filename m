From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flite: add audiobackend option
Date: Thu, 22 Jun 2023 13:12:34 +0000
Message-ID: <239194.rc1238509891@nixpkgs.nixlore.dev>
In-Reply-To: <239194.rc1238475110@nixpkgs.nixlore.dev>
References: <239194@nixpkgs.nixlore.dev> <239194.rc1238475110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239194#discussion_r1238509891
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/flite/default.nix b/pkgs/development/libraries/flite/default.nix
> @@ -1,4 +1,4 @@
> -{ lib, stdenv, fetchFromGitHub, alsa-lib, fetchpatch }:
> +{ lib, stdenv, fetchFromGitHub, alsa-lib, fetchpatch, libpulseaudio, withPulse ? false }:

awesome idea! i just implemented this :)
