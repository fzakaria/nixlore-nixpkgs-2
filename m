From: "shnarazk" <shnarazk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kissat: init at 2.0.1
Date: Fri, 24 Sep 2021 09:02:00 +0000
Message-ID: <139294.rc715442624@nixpkgs.nixlore.dev>
In-Reply-To: <139294.rc715408505@nixpkgs.nixlore.dev>
References: <139294@nixpkgs.nixlore.dev> <139294.rc715408505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139294#discussion_r715442624
X-GitHub-Login: shnarazk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/kissat/default.nix b/pkgs/applications/science/logic/kissat/default.nix
> @@ -0,0 +1,55 @@
> +{ lib, stdenv, fetchFromGitHub, drat-trim }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "kissat";
> +  version = "2.0.1-abfa45f";

There's no official (or tag) release yet. I can't guarantee but I think this commit is the only one for 2.0.1. So I'd like to take 'kissat-2.0.1'.
