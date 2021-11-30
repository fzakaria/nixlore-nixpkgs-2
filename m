From: "joshua-cooper" <joshua-cooper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinentry-bemenu: init at 0.9.0
Date: Tue, 30 Nov 2021 01:33:27 +0000
Message-ID: <146613.rc758862946@nixpkgs.nixlore.dev>
In-Reply-To: <146613.rc758707585@nixpkgs.nixlore.dev>
References: <146613@nixpkgs.nixlore.dev> <146613.rc758707585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146613#discussion_r758862946
X-GitHub-Login: joshua-cooper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pinentry-bemenu/default.nix b/pkgs/tools/security/pinentry-bemenu/default.nix
> @@ -0,0 +1,25 @@
> +{ lib, stdenv, fetchFromGitHub, meson, ninja, pkg-config, libassuan
> +, libgpg-error, popt, bemenu }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "pinentry-bemenu";
> +  version = "0.6.0";

Thanks! I've updated the version.
