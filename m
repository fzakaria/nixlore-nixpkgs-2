From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdal: 2.4.0 -> 2.4.3
Date: Mon, 12 Dec 2022 10:56:46 +0000
Message-ID: <205757.c1346269729@nixpkgs.nixlore.dev>
In-Reply-To: <205757@nixpkgs.nixlore.dev>
References: <205757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205757#issuecomment-1346269729
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cloudcompare build error message with this PDAL PR:

```
/nix/store/x78aj8dsf81fhdllm3m1f0b1wz6is2ny-cgal-5.5.1/include/CGAL/Constrained_triangulation_2.h:50:24: note: declared here
   50 | struct CGAL_DEPRECATED No_intersection_tag :
      |                        ^~~~~~~~~~~~~~~~~~~
make[2]: *** [libs/qCC_db/extern/CCCoreLib/CMakeFiles/CCCoreLib.dir/build.make:146: libs/qCC_db/extern/CCCoreLib/CMakeFiles/CCCoreLib.dir/src/Delaunay2dMesh.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
[ 25%] Linking CXX static library libE57Format.a
[ 25%] Built target E57Format
make[1]: *** [CMakeFiles/Makefile2:3370: libs/qCC_db/extern/CCCoreLib/CMakeFiles/CCCoreLib.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 25%] Linking CXX static library libQCustomPlot.a
[ 25%] Built target QCustomPlot
[ 25%] Linking CXX static library libQPOISSON_RECON_LIB.a
[ 25%] Built target QPOISSON_RECON_LIB
make: *** [Makefile:136: all] Error 2
```
