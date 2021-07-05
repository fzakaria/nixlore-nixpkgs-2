From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] petsc: refactor using mpi and p4est
Date: Mon, 05 Jul 2021 21:16:45 +0000
Message-ID: <128856.rc664129000@nixpkgs.nixlore.dev>
In-Reply-To: <128856.rc664057128@nixpkgs.nixlore.dev>
References: <128856@nixpkgs.nixlore.dev> <128856.rc664057128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128856#discussion_r664129000
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/petsc/default.nix b/pkgs/development/libraries/science/math/petsc/default.nix
> @@ -30,23 +54,31 @@ stdenv.mkDerivation rec {
>      patchShebangs .

> Which is for --host and which for --build I wouldn't want to guess, so maybe just using the paths is ok.

You don't need to specify this. Just list the paths you want to patch. Having . is very slow for a lot of files and should be avoided.
