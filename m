From: "kubukoz" <kubukoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OpenJDK: expose more versions
Date: Thu, 25 Nov 2021 02:37:33 +0000
Message-ID: <143836.c978769176@nixpkgs.nixlore.dev>
In-Reply-To: <143836@nixpkgs.nixlore.dev>
References: <143836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143836#issuecomment-978769176
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 143836` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  13 packages marked as broken and skipped:

- gscan2pdf
- impressive
- jboss
- octave-jit
- odpdown
- openfire
- picolisp
- plm
- portmod
- python38Packages.skein
- python39Packages.skein
- shattered-pixel-dungeon
- vuze

  4 packages failed to build:

- dcs
- librsb
- python38Packages.hydra
- scenic-view

  137 packages built:

- ammonite (ammonite_2_13)
- ammonite_2_12
- apkleaks
- apksigcopier
- apktool
- asciidoc-full-with-plugins
- asciidoctorj
- aspectj
- astrolabe-generator
- awstats
- axis2
- basex
- bfg-repo-cleaner
- bftools
- bloop
- boot
- briss
- cfr
- clooj
- closurecompiler
- confluent-platform
- davmail
- ditaa
- domination
- emem
- emscripten
- epubcheck
- ergo
- exhibitor
- fabric-installer
- fdroidserver
- flink
- flyway
- frostwire
- gama
- geoipjava
- global-platform-pro
- gogui
- google-java-format
- gpsprune
- gradle (gradle_7)
- groove
- groovy
- haskellPackages.hzk
- haxePackages.hxjava
- hsqldb
- html5validator
- hydraAntLogger
- jadx
- jameica
- java-language-server
- jbang
- jd-gui
- jdiskreport
- jedit
- jenkins
- jflex
- jing (jing-trang)
- jmeter
- jmusicbot
- jruby
- jsvc
- jugglinglab
- key
- kotlin
- kotlin-native
- leiningen
- liquibase
- logisim
- logisim-evolution
- lombok
- lumo
- ma1sd
- macse
- mars-mips
- maven (maven3)
- micronaut
- minc_widgets
- minecraft-server
- mkgmap
- mkgmap-splitter
- msgviewer
- octave
- octaveFull
- opa
- optifine
- papermc
- pdftk
- perl532Packages.NetZooKeeper
- perl534Packages.NetZooKeeper
- picard-tools
- plantuml
- plantuml-server
- prometheus-jmx-httpserver
- python38Packages.omegaconf
- python38Packages.pytm
- python38Packages.sphinxcontrib-plantuml
- python39Packages.hydra
- python39Packages.omegaconf
- python39Packages.pytm
- python39Packages.sphinxcontrib-plantuml
- quantomatic
- rascal
- riemann
- saxon
- saxon-he
- saxonb (saxonb_8_8)
- saxonb_9_1
- sbt (simpleBuildTool)
- sbt-extras
- sbt-with-scala-native
- selendroid
- selenium-server-standalone
- seyren
- snpeff
- solr
- sonar-scanner-cli
- sourcetrail
- spring-boot-cli
- sshoogr
- storm
- subgit
- subsonic
- swingsane
- tabula
- tabula-java
- tomcat-native
- tomcat_connectors
- umlet
- varscan
- vassal
- visualvm
- weka
- xmloscopy
- yuicompressor
- zipkin
- zookeeper_mt

Failed build details
```
error: builder for '/nix/store/80r752dv2qfwm8alnajn1n5a4mdmghaf-scenic-view-11.0.2.drv' failed with exit code 1;
       last 10 log lines:
       >
       > You can use '--warning-mode all' to show the individual deprecation warnings and determine if they come from your own scripts or plugins.
       >
       > See https://docs.gradle.org/7.3/userguide/command_line_interface.html#sec:command_line_warnings
       >
       > BUILD FAILED in 13s
       > 1 actionable task: 1 executed
       >
       >
       > <-------------> 0% WAITING> IDLE
       For full logs, run 'nix log /nix/store/80r752dv2qfwm8alnajn1n5a4mdmghaf-scenic-view-11.0.2.drv'.
error: builder for '/nix/store/wh2hplyzg5dk1gdla38d57anbh0rppkp-librsb-1.2.0.9.drv' failed with exit code 2;
       last 10 log lines:
       > In file included from ./rsb_test_matops.h:78:
       > ./rsb_common.h:56:10: fatal error: 'omp.h' file not found
       > #include <omp.h>
       >          ^~~~~~~
       > 1 error generated.
       > make[2]: *** [Makefile:1864: rsbench-rsbench.o] Error 1
       > make[2]: Leaving directory '/private/tmp/nix-build-librsb-1.2.0.9.drv-1/librsb-1.2.0.9'
       > make[1]: *** [Makefile:2078: all-recursive] Error 1
       > make[1]: Leaving directory '/private/tmp/nix-build-librsb-1.2.0.9.drv-1/librsb-1.2.0.9'
       > make: *** [Makefile:969: all] Error 2
       For full logs, run 'nix log /nix/store/wh2hplyzg5dk1gdla38d57anbh0rppkp-librsb-1.2.0.9.drv'.
error: builder for '/nix/store/7iryryjsqlvzxnsf33aq8gynpcihjf36-dcs-unstable-2021-04-07.drv' failed with exit code 1;
       last 10 log lines:
       >       __cgo_e594035b463f_Cfunc_p4nenc256v32 in _x002.o
       >      (maybe you meant: __cgo_e594035b463f_Cfunc_p4nenc256v32)
       >   "_p4nenc32", referenced from:
       >       __cgo_e594035b463f_Cfunc_p4nenc32 in _x002.o
       >      (maybe you meant: __cgo_e594035b463f_Cfunc_p4nenc32)
       >   "_p4nzenc32", referenced from:
       >       __cgo_e594035b463f_Cfunc_p4nzenc32 in _x002.o
       >      (maybe you meant: __cgo_e594035b463f_Cfunc_p4nzenc32)
       > ld: symbol(s) not found for architecture x86_64
       > clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
       For full logs, run 'nix log /nix/store/7iryryjsqlvzxnsf33aq8gynpcihjf36-dcs-unstable-2021-04-07.drv'.
error: builder for '/nix/store/zi4rwwln0ycb02a82lw0cww999li1kmp-python3.8-hydra-1.1.1.drv' failed with exit code 1;
       last 10 log lines:
       > tests/test_core_utils.py: 1 warning
       >   /private/tmp/nix-build-python3.8-hydra-1.1.1.drv-0/source/hydra/_internal/core_plugins/importlib_resources_config_source.py:66: DeprecationWarning: is_resource is deprecated. Use files() instead. Refer to https://importlib-resources.readthedocs.io/en/latest/using.html#migrating-from-legacy for migration advice.
       >     ret = resources.is_resource(self.path, "__init__.py")  # type:ignore
       >
       > -- Docs: https://docs.pytest.org/en/stable/warnings.html
       > =========================== short test summary info ============================
       > FAILED tests/test_examples/test_advanced_config_search_path.py::test_config_search_path[args0-expected0-None]
       > FAILED tests/test_examples/test_advanced_config_search_path.py::test_config_search_path[args1-expected1-None]
       > FAILED tests/test_examples/test_advanced_config_search_path.py::test_config_search_path[args2-expected2-Could not find 'dataset/imagenet']
       > = 3 failed, 1942 passed, 120 skipped, 3 deselected, 1 xfailed, 81 warnings in 114.48s (0:01:54) =
       For full logs, run 'nix log /nix/store/zi4rwwln0ycb02a82lw0cww999li1kmp-python3.8-hydra-1.1.1.drv'.
error: 4 dependencies of derivation '/nix/store/5kk9lbi8srl7vc0maybvcw11x75yqngz-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/d7nq48r4gv42pbqs00fyhqpnih4hl973-review-shell.drv' failed to build
```
