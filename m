From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: corectrl fails to build on master
Date: Sat, 22 Oct 2022 20:02:42 +0000
Message-ID: <197263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197263
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: builder for '/nix/store/wbwf79x4xkppacn9ssgz8p57yv0hn6wg-corectrl-1.2.7.drv' failed with exit code 2;
       last 10 log lines:
       > [ 92%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/pm/powerstate/pmpowerstatemodeqmlitem.cpp.o
       > [ 92%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/fan/fanmodeqmlitem.cpp.o
       > [ 92%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/fan/auto/fanautoqmlitem.cpp.o
       > [ 93%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/fan/fixed/fanfixedqmlitem.cpp.o
       > [ 93%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/amd/fan/curve/fancurveqmlitem.cpp.o
       > [ 93%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/cpu/cpufreqqmlitem.cpp.o
       > [ 94%] Building CXX object src/CMakeFiles/corectrl_lib.dir/core/components/controls/cpu/cpufreqmodeqmlitem.cpp.o
       > [ 94%] Linking CXX shared library libcorectrl.so
       > [ 94%] Built target corectrl_lib
       > make: *** [Makefile:136: all] Error 2
       For full logs, run 'nix log /nix/store/wbwf79x4xkppacn9ssgz8p57yv0hn6wg-corectrl-1.2.7.drv'.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/197263
