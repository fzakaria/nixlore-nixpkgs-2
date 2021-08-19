From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add OCaml packages
Date: Thu, 19 Aug 2021 14:33:31 +0000
Message-ID: <134657.rc692169338@nixpkgs.nixlore.dev>
In-Reply-To: <134657.patch.1db2148d3e7b@nixpkgs.nixlore.dev>
References: <134657@nixpkgs.nixlore.dev> <134657.patch.1db2148d3e7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134657#discussion_r692169338
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/callipyge/default.nix b/pkgs/development/ocaml-modules/callipyge/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +, fmt
> +}:
> +
> +buildDunePackage rec {
> +  pname = "callipyge";
> +  version = "0.2";
> +
> +  src = fetchFromGitHub {

Use <https://github.com/oklm-wsh/Callipyge/releases/download/v0.2/callipyge-0.2.tbz> here which is the proper release tarball also used by OPAM.
