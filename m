From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scream: 3.4 -> 3.6
Date: Mon, 12 Apr 2021 23:55:52 +0000
Message-ID: <99414.rc612026543@nixpkgs.nixlore.dev>
In-Reply-To: <99414.rc611259197@nixpkgs.nixlore.dev>
References: <99414@nixpkgs.nixlore.dev> <99414.rc611259197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99414#discussion_r612026543
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/scream/default.nix b/pkgs/applications/audio/scream/default.nix
> @@ -0,0 +1,44 @@
> +{ stdenv, lib, fetchFromGitHub, cmake, pkg-config
> +, alsaSupport ? true, alsaLib
> +, pulseSupport ? false, libpulseaudio

Looking at more packages define it in the package itself: https://search.nix.gsc.io/?q=config.pulseaudio&i=nope&files=&repos=

It makes it clear when the option changes without changing files.
