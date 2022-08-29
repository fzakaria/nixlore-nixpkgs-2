From: "DanielSiepmann" <DanielSiepmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purple-signald: fix output path
Date: Mon, 29 Aug 2022 15:27:48 +0000
Message-ID: <188387.c1230475032@nixpkgs.nixlore.dev>
In-Reply-To: <188387@nixpkgs.nixlore.dev>
References: <188387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188387#issuecomment-1230475032
X-GitHub-Login: DanielSiepmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you post one final build log, and then it looks good to go!

Sure :)

```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/xvsjkf0gg07xnnhps3pklwap6rpyai53-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
fixing libtool script ./submodules/MegaMimes/build-aux/ltmain.sh
./submodules/MegaMimes/configure
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
build flags: SHELL=/nix/store/3j918i1nbwhby0y38bn2r438rjhh8f4d-bash-5.1-p16/bin/bash
gcc -c comms.c -O0 -g -ggdb -Wall -DSIGNALD_PLUGIN_VERSION='"0.11.0~git"' -DMARKDOWN_PIDGIN -std=c99 -fPIC -Ipurple2compat `pkg-co>
In file included from /nix/store/1x86jfiwsp5qi448fcdkkzn7vmx4krv2-glibc-2.35-163-dev/include/errno.h:25,
                 from comms.c:1:
/nix/store/1x86jfiwsp5qi448fcdkkzn7vmx4krv2-glibc-2.35-163-dev/include/features.h:412:4: warning: #warning _FORTIFY_SOURCE require>
  412 | #  warning _FORTIFY_SOURCE requires compiling with optimization (-O)
      |    ^~~~~~~
gcc -c contacts.c -O0 -g -ggdb -Wall -DSIGNALD_PLUGIN_VERSION='"0.11.0~git"' -DMARKDOWN_PIDGIN -std=c99 -fPIC -Ipurple2compat `pkg>
In file included from /nix/store/1x86jfiwsp5qi448fcdkkzn7vmx4krv2-glibc-2.35-163-dev/include/bits/libc-header-start.h:33,
                 from /nix/store/1x86jfiwsp5qi448fcdkkzn7vmx4krv2-glibc-2.35-163-dev/include/limits.h:26,
                 from /nix/store/jdc41bl531bw84wi82y6gvij34q5m24a-gcc-11.3.0/lib/gcc/x86_64-unknown-linux-gnu/11.3.0/include-fixed>
                 from /nix/store/jdc41bl531bw84wi82y6gvij34q5m24a-gcc-11.3.0/lib/gcc/x86_64-unknown-linux-gnu/11.3.0/include-fixed>
                 from /nix/store/jdc41bl531bw84wi82y6gvij34q5m24a-gcc-11.3.0/lib/gcc/x86_64-unknown-linux-gnu/11.3.0/include-fixed>
                 from /nix/store/hwfw0q5plnqv7qqyz41i9jj9df5p556c-glib-2.72.3/lib/glib-2.0/include/glibconfig.h:11,
                 from /nix/store/ggwhz4q99p3sw38sz7bd7fwk61b7pslj-glib-2.72.3-dev/include/glib-2.0/glib/gtypes.h:32,
                 from /nix/store/ggwhz4q99p3sw38sz7bd7fwk61b7pslj-glib-2.72.3-dev/include/glib-2.0/glib/galloca.h:32,
                 from /nix/store/ggwhz4q99p3sw38sz7bd7fwk61b7pslj-glib-2.72.3-dev/include/glib-2.0/glib.h:30,
                 from /nix/store/maf4a5lyaijfxbzix7icha98019wbmkl-pidgin-2.14.10/include/libpurple/purple.h:36,
                 from purple_compat.h:19,
                 from libsignald.h:17,
                 from contacts.c:1:
/nix/store/1x86jfiwsp5qi448fcdkkzn7vmx4krv2-glibc-2.35-163-dev/include/features.h:412:4: warning: #warning _FORTIFY_SOURCE require>
  412 | #  warning _FORTIFY_SOURCE requires compiling with optimization (-O)
      |    ^~~~~~~
gcc -c direct.c -O0 -g -ggdb -Wall -DSIGNALD_PLUGIN_VERSION='"0.11.0~git"' -DMARKDOWN_PIDGIN -std=c99 -fPIC -Ipurple2compat `pkg-c>
In file included from /nix/store/1x86jfiwsp5qi448fcdkkzn7vmx4krv2-glibc-2.35-163-dev/include/bits/libc-header-start.h:33,
...skipping...
   30 |     kill(pid, SIGTERM);
      |     ^~~~
gcc -O0 -g -ggdb -Wall -DSIGNALD_PLUGIN_VERSION='"0.11.0~git"' -DMARKDOWN_PIDGIN -std=c99 -fPIC -Ipurple2compat `pkg-config purple>
In file included from /nix/store/1x86jfiwsp5qi448fcdkkzn7vmx4krv2-glibc-2.35-163-dev/include/bits/libc-header-start.h:33,
                 from /nix/store/1x86jfiwsp5qi448fcdkkzn7vmx4krv2-glibc-2.35-163-dev/include/string.h:26,
                 from submodules/MegaMimes/src/MegaMimes.c:2:
/nix/store/1x86jfiwsp5qi448fcdkkzn7vmx4krv2-glibc-2.35-163-dev/include/features.h:412:4: warning: #warning _FORTIFY_SOURCE require>
  412 | #  warning _FORTIFY_SOURCE requires compiling with optimization (-O)
      |    ^~~~~~~
gcc -O0 -g -ggdb -Wall -DSIGNALD_PLUGIN_VERSION='"0.11.0~git"' -DMARKDOWN_PIDGIN -std=c99 -fPIC -Ipurple2compat `pkg-config purple>
In file included from /nix/store/1x86jfiwsp5qi448fcdkkzn7vmx4krv2-glibc-2.35-163-dev/include/assert.h:35,
                 from submodules/QR-Code-generator/c/qrcodegen.c:24:
/nix/store/1x86jfiwsp5qi448fcdkkzn7vmx4krv2-glibc-2.35-163-dev/include/features.h:412:4: warning: #warning _FORTIFY_SOURCE require>
  412 | #  warning _FORTIFY_SOURCE requires compiling with optimization (-O)
      |    ^~~~~~~
gcc -Wl,-z,relro -shared comms.o contacts.o direct.o groups.o link.o message.o libsignald.o login.o signald_procmgmt.o submodules/>
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
glibPreInstallPhase
@nix { "action": "setPhase", "phase": "installPhase" }
installing
install flags: SHELL=/nix/store/3j918i1nbwhby0y38bn2r438rjhh8f4d-bash-5.1-p16/bin/bash gsettingsschemadir=/nix/store/3qcvmqry6d963>
install -Dm644 "libsignald.so" "/nix/store/3qcvmqry6d963rj8fwdvwh5lzczs4wil-purple-signald-0.11.0/lib/purple-2/libsignald.so"
install -Dm644 icons/16/signal.png "/nix/store/3qcvmqry6d963rj8fwdvwh5lzczs4wil-purple-signald-0.11.0/share/pixmaps/pidgin/protoco>
install -Dm644 icons/22/signal.png "/nix/store/3qcvmqry6d963rj8fwdvwh5lzczs4wil-purple-signald-0.11.0/share/pixmaps/pidgin/protoco>
install -Dm644 icons/48/signal.png "/nix/store/3qcvmqry6d963rj8fwdvwh5lzczs4wil-purple-signald-0.11.0/share/pixmaps/pidgin/protoco>
@nix { "action": "setPhase", "phase": "dropIconThemeCache" }
dropIconThemeCache
@nix { "action": "setPhase", "phase": "glibPreFixupPhase" }
glibPreFixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3qcvmqry6d963rj8fwdvwh5lzczs4wil-purple-signald-0.11.0
shrinking /nix/store/3qcvmqry6d963rj8fwdvwh5lzczs4wil-purple-signald-0.11.0/lib/purple-2/libsignald.so
strip is /nix/store/3d9zjv5vaqjxb9kwbdqsd194alwm97x1-gcc-wrapper-11.3.0/bin/strip
stripping (with command strip and flags -S) in /nix/store/3qcvmqry6d963rj8fwdvwh5lzczs4wil-purple-signald-0.11.0/lib
patching script interpreter paths in /nix/store/3qcvmqry6d963rj8fwdvwh5lzczs4wil-purple-signald-0.11.0
checking for references to /build/ in /nix/store/3qcvmqry6d963rj8fwdvwh5lzczs4wil-purple-signald-0.11.0...
```
