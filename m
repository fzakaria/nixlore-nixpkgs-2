From: "putchar" <putchar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add OCaml packages
Date: Wed, 18 Aug 2021 22:12:45 +0000
Message-ID: <134657.rc691639840@nixpkgs.nixlore.dev>
In-Reply-To: <134657.patch.1db2148d3e7b@nixpkgs.nixlore.dev>
References: <134657@nixpkgs.nixlore.dev> <134657.patch.1db2148d3e7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134657#discussion_r691639840
X-GitHub-Login: putchar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/callipyge/default.nix b/pkgs/development/ocaml-modules/callipyge/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +buildDunePackage rec {
> +  pname = "callipyge";
> +  version = "0.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "oklm-wth";
> +    repo = "Callipyge";

i think the repo should be 
`callipyge` instead of `Callipyge`
