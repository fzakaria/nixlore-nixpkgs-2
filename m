From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maiko: init at 2021-04-14
Date: Sun, 25 Apr 2021 11:03:45 +0000
Message-ID: <120586.rc619796397@nixpkgs.nixlore.dev>
In-Reply-To: <120586.rc619792046@nixpkgs.nixlore.dev>
References: <120586@nixpkgs.nixlore.dev> <120586.rc619792046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120586#discussion_r619796397
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/maiko/default.nix b/pkgs/misc/emulators/maiko/default.nix
> @@ -0,0 +1,26 @@
> +{ lib, stdenv, fetchFromGitHub, cmake, libX11 }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "maiko";
> +  version = "2021-04-14";

I don't think that the developers intend to cut releases so adding unstable would be misleading.
