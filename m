From: "jedbrown" <jedbrown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] petsc: refactor using mpi and p4est
Date: Mon, 05 Jul 2021 19:05:29 +0000
Message-ID: <128856.rc664094178@nixpkgs.nixlore.dev>
In-Reply-To: <128856.rc664057128@nixpkgs.nixlore.dev>
References: <128856@nixpkgs.nixlore.dev> <128856.rc664057128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128856#discussion_r664094178
X-GitHub-Login: jedbrown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/petsc/default.nix b/pkgs/development/libraries/science/math/petsc/default.nix
> @@ -30,23 +54,31 @@ stdenv.mkDerivation rec {
>      patchShebangs .

You can run `/path/to/my/python configure --options` instead of hacking the script.
