From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdal: 2.4.0 -> 2.4.3
Date: Mon, 12 Dec 2022 11:02:00 +0000
Message-ID: <205757.c1346276262@nixpkgs.nixlore.dev>
In-Reply-To: <205757@nixpkgs.nixlore.dev>
References: <205757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205757#issuecomment-1346276262
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cloudcompare build error message without this PDAL PR:
```
make[2]: *** Waiting for unfinished jobs....
[ 24%] Building CXX object plugins/core/IO/qE57IO/extern/libE57Format/CMakeFiles/E57Format.dir/src/E57Exception.cpp.o
[ 24%] Building CXX object plugins/core/IO/qE57IO/extern/libE57Format/CMakeFiles/E57Format.dir/src/E57Format.cpp.o
[ 24%] Building CXX object plugins/core/IO/qE57IO/extern/libE57Format/CMakeFiles/E57Format.dir/src/E57SimpleData.cpp.o
[ 24%] Building CXX object plugins/core/IO/qE57IO/extern/libE57Format/CMakeFiles/E57Format.dir/src/E57SimpleReader.cpp.o
[ 24%] Building CXX object plugins/core/IO/qE57IO/extern/libE57Format/CMakeFiles/E57Format.dir/src/E57SimpleWriter.cpp.o
[ 25%] Building CXX object plugins/core/IO/qE57IO/extern/libE57Format/CMakeFiles/E57Format.dir/src/E57XmlParser.cpp.o
make[1]: *** [CMakeFiles/Makefile2:3370: libs/qCC_db/extern/CCCoreLib/CMakeFiles/CCCoreLib.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 25%] Linking CXX static library libQRANSAC_SD_PRIM_SHAPES_LIB.a
[ 25%] Built target QRANSAC_SD_PRIM_SHAPES_LIB
[ 25%] Linking CXX static library libE57Format.a
[ 25%] Built target E57Format
[ 25%] Linking CXX static library libQCustomPlot.a
[ 25%] Built target QCustomPlot
[ 25%] Linking CXX static library libQPOISSON_RECON_LIB.a
[ 25%] Built target QPOISSON_RECON_LIB
make: *** [Makefile:136: all] Error 2
```
