From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] midi-trigger: init at 0.0.4
Date: Sun, 24 Jul 2022 23:18:55 +0000
Message-ID: <182015.rc928325451@nixpkgs.nixlore.dev>
In-Reply-To: <182015.rc928162090@nixpkgs.nixlore.dev>
References: <182015@nixpkgs.nixlore.dev> <182015.rc928162090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182015#discussion_r928325451
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/midi-trigger/default.nix b/pkgs/applications/audio/midi-trigger/default.nix
> @@ -0,0 +1,33 @@
> +{ lib, stdenv, fetchFromGitHub, pkg-config, lv2 }:
> +stdenv.mkDerivation rec {

@SuperSandro2000 then maybe let’s keep `stdenv`? The app supports builds both with `clang` and `gcc`. Let’s keep native compiler for the platform?
