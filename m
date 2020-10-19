From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noise-suppression-for-voice: init at 2020-10-12
Date: Mon, 19 Oct 2020 06:45:13 +0000
Message-ID: <100688.rc507508178@nixpkgs.nixlore.dev>
In-Reply-To: <100688.patch.c24433bedb0c@nixpkgs.nixlore.dev>
References: <100688@nixpkgs.nixlore.dev> <100688.patch.c24433bedb0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100688#discussion_r507508178
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/noise-suppression-for-voice/default.nix b/pkgs/development/libraries/noise-suppression-for-voice/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, fetchgit, cmake }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "noise-supression-for-voice";
> +  version = "2020-10-12";
> +
> +  src = fetchgit {

Prefer `fetchFromGitHub` here, for lightweight tarballs from github's API: https://nixos.org/manual/nixpkgs/stable/#sec-sources
