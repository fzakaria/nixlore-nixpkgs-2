From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] midi-trigger: init at 0.0.4
Date: Sat, 23 Jul 2022 20:59:34 +0000
Message-ID: <182015.rc928164623@nixpkgs.nixlore.dev>
In-Reply-To: <182015.rc928162090@nixpkgs.nixlore.dev>
References: <182015@nixpkgs.nixlore.dev> <182015.rc928162090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182015#discussion_r928164623
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/midi-trigger/default.nix b/pkgs/applications/audio/midi-trigger/default.nix
> @@ -0,0 +1,33 @@
> +{ lib, stdenv, fetchFromGitHub, pkg-config, lv2 }:
> +stdenv.mkDerivation rec {

I mean when you change `stdenv` to `gccStdenv` I just assume by the name it’s always using GCC.
