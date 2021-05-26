From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crackle: init at unstable-2020-12-13
Date: Wed, 26 May 2021 07:17:57 +0000
Message-ID: <124172.rc639461789@nixpkgs.nixlore.dev>
In-Reply-To: <124172.rc637591360@nixpkgs.nixlore.dev>
References: <124172@nixpkgs.nixlore.dev> <124172.rc637591360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124172#discussion_r639461789
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/crackle/default.nix b/pkgs/tools/networking/crackle/default.nix
> @@ -0,0 +1,24 @@
> +{ lib, stdenv, fetchFromGitHub, libpcap, coreutils }:
> +
> +stdenv.mkDerivation {
> +  pname = "crackle";
> +  version = "unstable-2020-12-13";

No release was made so far.
