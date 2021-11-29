From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinentry-bemenu: init at 0.9.0
Date: Mon, 29 Nov 2021 20:22:45 +0000
Message-ID: <146613.rc758707585@nixpkgs.nixlore.dev>
In-Reply-To: <146613.patch.1389f383e9d8@nixpkgs.nixlore.dev>
References: <146613@nixpkgs.nixlore.dev> <146613.patch.1389f383e9d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146613#discussion_r758707585
X-GitHub-Login: Ma27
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

There's already a v0.7: https://github.com/t-8ch/pinentry-bemenu/releases/tag/v0.7.0
