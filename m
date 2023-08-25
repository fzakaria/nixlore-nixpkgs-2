From: "Ashvith10" <Ashvith10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: libhelium
Date: Fri, 25 Aug 2023 07:47:05 +0000
Message-ID: <250997.c1692921128@nixpkgs.nixlore.dev>
In-Reply-To: <250997@nixpkgs.nixlore.dev>
References: <250997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250997#issuecomment-1692921128
X-GitHub-Login: Ashvith10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies, I'll add the logs to make sure that something trying to resolve the meson issue might come across this:
```console
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/gnzpj1xsbl415lvqqxcnl79qr839jihn-libbismuth
source root is libbismuth
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
meson flags: --buildtype=plain         --libdir=/nix/store/gnhrbc06hqxhja7bi9c6g8xpgx0a7x77-bismuth-1.6.1/lib --libexecdir=/nix/store/gnhrbc06hqxhja7bi9c6g8xpgx0a7x77-bismuth-1.6.1/libexec         --bindir=/nix/store/gnhrbc06hqxhja7bi9c6g8xpgx0a7x77-bismuth-1.6.1/bin --sbindir=/nix/store/gnhrbc06hqxhja7bi9c6g8xpgx0a7x77-bismuth-1.6.1/sbin         --includedir=/nix/store/gnhrbc06hqxhja7bi9c6g8xpgx0a7x77-bismuth-1.6.1/include         --mandir=/nix/store/gnhrbc06hqxhja7bi9c6g8xpgx0a7x77-bismuth-1.6.1/share/man --infodir=/nix/store/gnhrbc06hqxhja7bi9c6g8xpgx0a7x77-bismuth-1.6.1/share/info         --localedir=/nix/store/gnhrbc06hqxhja7bi9c6g8xpgx0a7x77-bismuth-1.6.1/share/locale         -Dauto_features=enabled         -Dwrap_mode=nodownload         --prefix=/nix/store/gnhrbc06hqxhja7bi9c6g8xpgx0a7x77-bismuth-1.6.1  
The Meson build system
Version: 1.2.0
Source dir: /build/libbismuth
Build dir: /build/libbismuth/build
Build type: native build
Project name: libbismuth
Project version: 1.0.0
C compiler for the host machine: gcc (gcc 12.3.0 "gcc (GCC) 12.3.0")
C linker for the host machine: gcc ld.bfd 2.40
Host machine cpu family: x86_64
Host machine cpu: x86_64
Compiler for C supports arguments -Wcast-align: YES 
Compiler for C supports arguments -Wdate-time: YES 
Compiler for C supports arguments -Werror=format-security -Werror=format=2: YES 
Compiler for C supports arguments -Wendif-labels: YES 
Compiler for C supports arguments -Werror=incompatible-pointer-types: YES 
Compiler for C supports arguments -Werror=missing-declarations: YES 
Compiler for C supports arguments -Werror=overflow: YES 
Compiler for C supports arguments -Werror=return-type: YES 
Compiler for C supports arguments -Werror=shift-count-overflow: YES 
Compiler for C supports arguments -Werror=shift-overflow=2: YES 
Compiler for C supports arguments -Werror=implicit-fallthrough=3: YES 
Compiler for C supports arguments -Wformat-nonliteral: YES 
Compiler for C supports arguments -Wformat-security: YES 
Compiler for C supports arguments -Winit-self: YES 
Compiler for C supports arguments -Wmaybe-uninitialized: YES 
Compiler for C supports arguments -Wmissing-field-initializers: YES 
Compiler for C supports arguments -Wmissing-include-dirs: YES 
Compiler for C supports arguments -Wmissing-noreturn: YES 
Compiler for C supports arguments -Wnested-externs: YES 
Compiler for C supports arguments -Wno-missing-field-initializers: YES 
Compiler for C supports arguments -Wno-sign-compare: YES 
Compiler for C supports arguments -Wno-strict-aliasing: YES 
Compiler for C supports arguments -Wno-unused-parameter: YES 
Compiler for C supports arguments -Wold-style-definition: YES 
Compiler for C supports arguments -Wpointer-arith: YES 
Compiler for C supports arguments -Wredundant-decls: YES 
Compiler for C supports arguments -Wshadow: YES 
Compiler for C supports arguments -Wstrict-prototypes: YES 
Compiler for C supports arguments -Wswitch-default: YES 
Compiler for C supports arguments -Wswitch-enum: YES 
Compiler for C supports arguments -Wtype-limits: YES 
Compiler for C supports arguments -Wundef: YES 
Compiler for C supports arguments -Wunused-function: YES 
Found pkg-config: /nix/store/bhn19xy6sva5vf6nzz5szljdyyvlnrib-pkg-config-wrapper-0.29.2/bin/pkg-config (0.29.2)
Program glib-compile-resources found: YES (/nix/store/84i5h9dhivs5j80k70nwz5446bvlxaax-glib-2.76.4-dev/bin/glib-compile-resources)
Configuring bis-version.h using configuration
Program glib-mkenums found: YES (/nix/store/84i5h9dhivs5j80k70nwz5446bvlxaax-glib-2.76.4-dev/bin/glib-mkenums)
Program glib-mkenums found: YES (/nix/store/84i5h9dhivs5j80k70nwz5446bvlxaax-glib-2.76.4-dev/bin/glib-mkenums)
Program glib-mkenums found: YES (/nix/store/84i5h9dhivs5j80k70nwz5446bvlxaax-glib-2.76.4-dev/bin/glib-mkenums)
Program glib-mkenums found: YES (/nix/store/84i5h9dhivs5j80k70nwz5446bvlxaax-glib-2.76.4-dev/bin/glib-mkenums)
Program gen-public-types.py found: YES (/build/libbismuth/src/gen-public-types.py)
Found pkg-config: /nix/store/bhn19xy6sva5vf6nzz5szljdyyvlnrib-pkg-config-wrapper-0.29.2/bin/pkg-config (0.29.2)
Run-time dependency gio-2.0 found: YES 2.76.4
Run-time dependency gtk4 found: YES 4.10.4
Run-time dependency glib-2.0 found: YES 2.76.4
Run-time dependency fribidi found: YES 1.0.13
Library m found: YES
Configuring config.h using configuration
Checking if "ld_supports_version_script" : links: YES 
Run-time dependency gobject-introspection-1.0 found: YES 1.76.1
Dependency gobject-introspection-1.0 found: YES 1.76.1 (cached)
Program g-ir-scanner found: YES (/nix/store/nvianfrmvnlkpzz5b9yibjcgmzwwsbcq-gobject-introspection-1.76.1-dev/bin/g-ir-scanner)
Dependency gobject-introspection-1.0 found: YES 1.76.1 (cached)
Program g-ir-compiler found: YES (/nix/store/nvianfrmvnlkpzz5b9yibjcgmzwwsbcq-gobject-introspection-1.76.1-dev/bin/g-ir-compiler)
Program vapigen found: YES (/nix/store/n60dn0m5w94pxj80n4ih62k77ky5jjks-vala-0.56.9/bin/vapigen)
Build targets in project: 11

libbismuth 1.0.0

  Options
    Introspection: True
    Vapi         : True

  User defined options
    auto_features: enabled
    bindir       : /nix/store/gnhrbc06hqxhja7bi9c6g8xpgx0a7x77-bismuth-1.6.1/bin
    buildtype    : plain
    includedir   : /nix/store/gnhrbc06hqxhja7bi9c6g8xpgx0a7x77-bismuth-1.6.1/include
    infodir      : /nix/store/gnhrbc06hqxhja7bi9c6g8xpgx0a7x77-bismuth-1.6.1/share/info
    libdir       : /nix/store/gnhrbc06hqxhja7bi9c6g8xpgx0a7x77-bismuth-1.6.1/lib
    libexecdir   : /nix/store/gnhrbc06hqxhja7bi9c6g8xpgx0a7x77-bismuth-1.6.1/libexec
    localedir    : /nix/store/gnhrbc06hqxhja7bi9c6g8xpgx0a7x77-bismuth-1.6.1/share/locale
    mandir       : /nix/store/gnhrbc06hqxhja7bi9c6g8xpgx0a7x77-bismuth-1.6.1/share/man
    prefix       : /nix/store/gnhrbc06hqxhja7bi9c6g8xpgx0a7x77-bismuth-1.6.1
    sbindir      : /nix/store/gnhrbc06hqxhja7bi9c6g8xpgx0a7x77-bismuth-1.6.1/sbin
    wrap_mode    : nodownload

Found ninja-1.11.1 at /nix/store/sxdnfgd4708mzaa5b0zcn8agpysyhmzy-ninja-1.11.1/bin/ninja
meson: enabled parallel building
meson: enabled parallel installing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
build flags: -j8
[1/45] Generating src/bis-resources_h with a custom command
[2/45] Generating src/bis-resources_c with a custom command
[3/45] Generating src/bis-enums-private.h with a custom command (wrapped by meson because command contains newlines, to capture output)
[4/45] Generating src/bis-enums-private.c with a custom command (wrapped by meson because command contains newlines, to capture output)
[5/45] Generating src/bis-enums.c with a custom command (wrapped by meson because command contains newlines, to capture output)
[6/45] Generating src/bis-enums.h with a custom command (wrapped by meson because command contains newlines, to capture output)
[7/45] Generating src/bis-public-types.c with a custom command (wrapped by meson to capture output)
FAILED: src/bis-public-types.c 
/nix/store/0a1194i61f8smpdrrqz2xm0g04vq01n3-meson-1.2.0/bin/meson --internal exe --capture src/bis-public-types.c -- /build/libbismuth/src/gen-public-types.py ../src/bis-animation.h ../src/bis-animation-target.h ../src/bis-animation-util.h ../src/bis-bin.h ../src/bis-carousel.h ../src/bis-carousel-indicator-dots.h ../src/bis-carousel-indicator-lines.h ../src/bis-latch.h ../src/bis-latch-layout.h ../src/bis-latch-scrollable.h ../src/bis-deprecation-macros.h ../src/bis-easing.h ../src/bis-enum-list-model.h ../src/bis-lapel.h ../src/bis-fold-threshold-policy.h ../src/bis-album.h ../src/bis-main.h ../src/bis-navigation-direction.h ../src/bis-spring-animation.h ../src/bis-spring-params.h ../src/bis-hugger.h ../src/bis-swipe-tracker.h ../src/bis-swipeable.h ../src/bis-timed-animation.h src/bis-version.h src/bis-enums.h
Traceback (most recent call last):
  File "/nix/store/0a1194i61f8smpdrrqz2xm0g04vq01n3-meson-1.2.0/bin/meson", line 9, in <module>
    sys.exit(main())
  File "/nix/store/0a1194i61f8smpdrrqz2xm0g04vq01n3-meson-1.2.0/lib/python3.10/site-packages/mesonbuild/mesonmain.py", line 294, in main
    return run(sys.argv[1:], launcher)
  File "/nix/store/0a1194i61f8smpdrrqz2xm0g04vq01n3-meson-1.2.0/lib/python3.10/site-packages/mesonbuild/mesonmain.py", line 282, in run
    return run_script_command(args[1], args[2:])
  File "/nix/store/0a1194i61f8smpdrrqz2xm0g04vq01n3-meson-1.2.0/lib/python3.10/site-packages/mesonbuild/mesonmain.py", line 223, in run_script_command
    return module.run(script_args)
  File "/nix/store/0a1194i61f8smpdrrqz2xm0g04vq01n3-meson-1.2.0/lib/python3.10/site-packages/mesonbuild/scripts/meson_exe.py", line 122, in run
    return run_exe(exe)
  File "/nix/store/0a1194i61f8smpdrrqz2xm0g04vq01n3-meson-1.2.0/lib/python3.10/site-packages/mesonbuild/scripts/meson_exe.py", line 66, in run_exe
    p = subprocess.Popen(cmd_args, env=child_env, cwd=exe.workdir,
  File "/nix/store/wlxpsdzfvdanfzh704qmgyzb42qvy4fr-python3-3.10.12/lib/python3.10/subprocess.py", line 971, in __init__
    self._execute_child(args, executable, preexec_fn, close_fds,
  File "/nix/store/wlxpsdzfvdanfzh704qmgyzb42qvy4fr-python3-3.10.12/lib/python3.10/subprocess.py", line 1751, in _execute_child
    self._posix_spawn(args, executable, env, restore_signals,
  File "/nix/store/wlxpsdzfvdanfzh704qmgyzb42qvy4fr-python3-3.10.12/lib/python3.10/subprocess.py", line 1696, in _posix_spawn
    self.pid = os.posix_spawn(executable, args, env, **kwargs)
FileNotFoundError: [Errno 2] No such file or directory: '/build/libbismuth/src/gen-public-types.py'
[8/45] Compiling C object src/libbismuth-1.so.1.p/meson-generated_.._bis-enums-private.c.o
[9/45] Compiling C object src/libbismuth-1.so.1.p/meson-generated_.._bis-resources.c.o
[10/45] Compiling C object src/libbismuth-1.so.1.p/bis-animation-util.c.o
[11/45] Compiling C object src/libbismuth-1.so.1.p/bis-bin.c.o
[12/45] Compiling C object src/libbismuth-1.so.1.p/bis-animation-target.c.o
[13/45] Compiling C object src/libbismuth-1.so.1.p/meson-generated_.._bis-enums.c.o
[14/45] Compiling C object src/libbismuth-1.so.1.p/bis-animation.c.o
ninja: build stopped: subcommand failed.
```
