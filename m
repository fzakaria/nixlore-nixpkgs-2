From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydra-unstable: 2022-02-07 -> 2022-05-03
Date: Fri, 20 May 2022 09:50:14 +0000
Message-ID: <173218.rc877960753@nixpkgs.nixlore.dev>
In-Reply-To: <173218.patch.e9e0ab3a03e7@nixpkgs.nixlore.dev>
References: <173218@nixpkgs.nixlore.dev> <173218.patch.e9e0ab3a03e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173218#discussion_r877960753
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/hydra/unstable.nix b/pkgs/development/tools/misc/hydra/unstable.nix
> @@ -152,18 +156,19 @@ stdenv.mkDerivation rec {
> [...]
> +      nix
>        perlDeps
>        perl
> -      nix
> -      postgresql # for running the tests
> -      nlohmann_json
> -      boost
> +      mdbook

this too
