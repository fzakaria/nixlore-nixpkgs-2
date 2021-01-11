From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Use mpi attribute consistently to provide a default MPI implementation
Date: Mon, 11 Jan 2021 01:27:17 +0000
Message-ID: <108983.rc554654262@nixpkgs.nixlore.dev>
In-Reply-To: <108983.patch.6dba41fbcb42@nixpkgs.nixlore.dev>
References: <108983@nixpkgs.nixlore.dev> <108983.patch.6dba41fbcb42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108983#discussion_r554654262
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/molecular-dynamics/lammps/default.nix b/pkgs/applications/science/molecular-dynamics/lammps/default.nix
> @@ -1,14 +1,14 @@
> [...]
>       "dipole" "granular" "kspace" "manybody" "mc" "misc" "molecule"
>       "opt" "peri" "qeq" "replica" "rigid" "shock" "snap" "srd" "user-reaxc"
>      ];
>      lammps_includes = "-DLAMMPS_EXCEPTIONS -DLAMMPS_GZIP -DLAMMPS_MEMALIGN=64";
> -    withMPI = (mpi != null);
>  in
>  stdenv.mkDerivation rec {
>    # LAMMPS has weird versioning converted to ISO 8601 format

line 31 has extra ().
