From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flitter: init at unstable-2020-10-05
Date: Tue, 12 Oct 2021 19:50:43 +0000
Message-ID: <122562.rc727443578@nixpkgs.nixlore.dev>
In-Reply-To: <122562.rc692189430@nixpkgs.nixlore.dev>
References: <122562@nixpkgs.nixlore.dev> <122562.rc692189430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122562#discussion_r727443578
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/flitter/default.nix b/pkgs/tools/misc/flitter/default.nix
> @@ -0,0 +1,53 @@
> +{ lib
> +, ocamlPackages
> +, fetchFromGitHub
> +, makeWrapper
> +, python3
> +}:
> +
> +ocamlPackages.buildDunePackage rec {

Yes, it's because it's just an executable. Maybe `hol_light` provides a library too?
