From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scream: 3.4 -> 3.6
Date: Mon, 12 Apr 2021 04:00:59 +0000
Message-ID: <99414.rc611313479@nixpkgs.nixlore.dev>
In-Reply-To: <99414.rc611259197@nixpkgs.nixlore.dev>
References: <99414@nixpkgs.nixlore.dev> <99414.rc611259197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99414#discussion_r611313479
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/scream/default.nix b/pkgs/applications/audio/scream/default.nix
> @@ -0,0 +1,44 @@
> +{ stdenv, lib, fetchFromGitHub, cmake, pkg-config
> +, alsaSupport ? true, alsaLib
> +, pulseSupport ? false, libpulseaudio

Referencing `config` inside the derivation feels a bit odd, and other packages seem to set it in all-packages.nix, so not sure about doing this?
