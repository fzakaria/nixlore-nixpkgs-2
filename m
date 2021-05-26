From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Conduit
Date: Wed, 26 May 2021 17:17:47 +0000
Message-ID: <124435.rc639952223@nixpkgs.nixlore.dev>
In-Reply-To: <124435.rc639933424@nixpkgs.nixlore.dev>
References: <124435@nixpkgs.nixlore.dev> <124435.rc639933424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124435#discussion_r639952223
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-conduit/default.nix b/pkgs/servers/matrix-conduit/default.nix
> @@ -0,0 +1,21 @@
> +{ stdenv, lib, fetchFromGitLab, rustPlatform, }:
> +rustPlatform.buildRustPackage rec {
> +  pname = "matrix-conduit";
> +  version = "unstable-2021-05-21";
> +
> +  src = fetchFromGitLab {
> +    owner = "famedly";
> +    repo = pname;

Right, that one got introduced in the name switch and didn't show up as an error because we've already fetched.
