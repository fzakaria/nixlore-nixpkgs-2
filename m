From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [20.09] nixUnstable: 2.4pre20201205_a5d85d0 -> 2.4pre20210308_1c0e3e4, hydra-unstable: 2020-10-20 -> 2021-03-10
Date: Thu, 11 Mar 2021 15:25:26 +0000
Message-ID: <115947.rc592455199@nixpkgs.nixlore.dev>
In-Reply-To: <115947.rc592447149@nixpkgs.nixlore.dev>
References: <115947@nixpkgs.nixlore.dev> <115947.rc592447149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115947#discussion_r592455199
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/hydra/common.nix b/pkgs/development/tools/misc/hydra/common.nix
> @@ -84,7 +84,7 @@ in stdenv.mkDerivation rec {
>        perlDeps perl nix
>        postgresql # for running the tests
>        nlohmann_json
> -      boost
> +      boost mdbook

Since this is a backport, I don't expect a fix, but apparently my chance to comment on the other PR has already left
