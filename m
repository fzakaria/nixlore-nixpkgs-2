From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fprintd-tod: fix build
Date: Tue, 05 Jul 2022 16:32:04 +0000
Message-ID: <180253.c1175256137@nixpkgs.nixlore.dev>
In-Reply-To: <180253@nixpkgs.nixlore.dev>
References: <180253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180253#issuecomment-1175256137
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whaaat?
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/5dhsyf1wir30cc0a0cki2g14l2vlizv0-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
applying patch /nix/store/q83cdi62z8bgxvg5hv21qlabfpyc2fs1-use-more-idiomatic-correct-embedded-shell-scripting
patching file doc/dbus/meson.build
applying patch /nix/store/6qliv4h7zpys2xpy446wbxly0d21m0h5-remove-pointless-copying-of-files-into-build-directory
patching file doc/dbus/meson.build
patching file src/meson.build
applying patch /nix/store/zd1bzbhvqpkl56g6b2likbhnk7v6mpcs-build-Do-not-use-positional-arguments-in-i18n.merge_file
patching file data/meson.build
patching script interpreter paths in tests/unittest_inspector.py
tests/unittest_inspector.py: interpreter directive changed from "#! /usr/bin/env python3" to "/nix/store/i6svmmq24wl4i10dx0m8blrpl3m3fq4b-python3-3.10.5/bin/python3"
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
meson flags: --buildtype=plain         --libdir=/nix/store/x4fm5gh19fy0pif44vd167hpa2q271j7-fprintd-tod-1.90.9/lib --libexecdir=/nix/store/x4fm5gh19fy0pif44vd167hpa2q271j7-fprintd-tod-1.90.9/libexec         --bindir=/nix/store/x4fm5gh19fy0pif44vd167hpa2q271j7-fprintd-tod-1.90.9/bin --sbindir=/nix/store/x4fm5gh19fy0pif44vd167hpa2q271j7-fprintd-tod-1.90.9/sbin         --includedir=/nix/store/x4fm5gh19fy0pif44vd167hpa2q271j7-fprintd-tod-1.90.9/include         --mandir=/nix/store/x4fm5gh19fy0pif44vd167hpa2q271j7-fprintd-tod-1.90.9/share/man --infodir=/nix/store/x4fm5gh19fy0pif44vd167hpa2q271j7-fprintd-tod-1.90.9/share/info         --localedir=/nix/store/x4fm5gh19fy0pif44vd167hpa2q271j7-fprintd-tod-1.90.9/share/locale         -Dauto_features=enabled         -Dwrap_mode=nodownload         --prefix=/nix/store/x4fm5gh19fy0pif44vd167hpa2q271j7-fprintd-tod-1.90.9 -Dgtk_doc=true -Dpam_modules_dir=/nix/store/x4fm5gh19fy0pif44vd167hpa2q271j7-fprintd-tod-1.90.9/lib/security -Dsysconfdir=/nix/store/x4fm5gh19fy0pif44vd167hpa2q271j7-fprintd-tod-1.90.9/etc -Ddbus_service_dir=/nix/store/x4fm5gh19fy0pif44vd167hpa2q271j7-fprintd-tod-1.90.9/share/dbus-1/system-services -Dsystemd_system_unit_dir=/nix/store/x4fm5gh19fy0pif44vd167hpa2q271j7-fprintd-tod-1.90.9/lib/systemd/system 
[1mThe Meson build system[0m
Version: 0.61.2
Source dir: [1m/build/source[0m
Build dir: [1m/build/source/build[0m
Build type: [1mnative build[0m
Project name: [1mfprintd[0m
Project version: [1m1.90.9[0m
C compiler for the host machine: [1mgcc[0m (gcc 11.3.0 "gcc (GCC) 11.3.0")
C linker for the host machine: [1mgcc[0m ld.bfd 2.38
Host machine cpu family: [1mx86_64[0m
Host machine cpu: [1mx86_64[0m
Compiler for C supports arguments -fno-strict-aliasing: [1;32mYES[0m 
Compiler for C supports arguments -Wcast-align: [1;32mYES[0m 
Compiler for C supports arguments -Werror=address: [1;32mYES[0m 
Compiler for C supports arguments -Werror=array-bounds: [1;32mYES[0m 
Compiler for C supports arguments -Werror=empty-body: [1;32mYES[0m 
Compiler for C supports arguments -Werror=implicit: [1;32mYES[0m 
Compiler for C supports arguments -Werror=init-self: [1;32mYES[0m 
Compiler for C supports arguments -Werror=int-to-pointer-cast: [1;32mYES[0m 
Compiler for C supports arguments -Werror=main: [1;32mYES[0m 
Compiler for C supports arguments -Werror=missing-braces: [1;32mYES[0m 
Compiler for C supports arguments -Werror=nonnull: [1;32mYES[0m 
Compiler for C supports arguments -Werror=pointer-to-int-cast: [1;32mYES[0m 
Compiler for C supports arguments -Werror=redundant-decls: [1;32mYES[0m 
Compiler for C supports arguments -Werror=return-type: [1;32mYES[0m 
Compiler for C supports arguments -Werror=sequence-point: [1;32mYES[0m 
Compiler for C supports arguments -Werror=trigraphs: [1;32mYES[0m 
Compiler for C supports arguments -Werror=write-strings: [1;32mYES[0m 
Compiler for C supports arguments -Wformat-nonliteral: [1;32mYES[0m 
Compiler for C supports arguments -Wformat-security: [1;32mYES[0m 
Compiler for C supports arguments -Wformat=2: [1;32mYES[0m 
Compiler for C supports arguments -Wignored-qualifiers: [1;32mYES[0m 
Compiler for C supports arguments -Wimplicit-function-declaration: [1;32mYES[0m 
Compiler for C supports arguments -Wlogical-op: [1;32mYES[0m 
Compiler for C supports arguments -Wmissing-declarations: [1;32mYES[0m 
Compiler for C supports arguments -Wmissing-format-attribute: [1;32mYES[0m 
Compiler for C supports arguments -Wmissing-include-dirs: [1;32mYES[0m 
Compiler for C supports arguments -Wmissing-noreturn: [1;32mYES[0m 
Compiler for C supports arguments -Wmissing-prototypes: [1;32mYES[0m 
Compiler for C supports arguments -Wnested-externs: [1;32mYES[0m 
Compiler for C supports arguments -Wold-style-definition: [1;32mYES[0m 
Compiler for C supports arguments -Wpointer-arith: [1;32mYES[0m 
Compiler for C supports arguments -Wshadow: [1;32mYES[0m 
Compiler for C supports arguments -Wstrict-prototypes: [1;32mYES[0m 
Compiler for C supports arguments -Wtype-limits: [1;32mYES[0m 
Compiler for C supports arguments -Wundef: [1;32mYES[0m 
Compiler for C supports arguments -Wunused: [1;32mYES[0m 
Compiler for C supports arguments -Wno-unused-parameter: [1;32mYES[0m 
Compiler for C supports arguments -Wno-pedantic: [1;32mYES[0m 
Found pkg-config: [1m/nix/store/r2d2ndspymv19dxm1s4nqqjrqkwhzpcp-pkg-config-wrapper-0.29.2/bin/pkg-config[0m (0.29.2)
Run-time dependency [1mglib-2.0[0m found: [1;32mYES[0m [36m2.72.2[0m
Run-time dependency [1mgio-2.0[0m found: [1;32mYES[0m [36m2.72.2[0m
Run-time dependency [1mgio-unix-2.0[0m found: [1;32mYES[0m [36m2.72.2[0m
Run-time dependency [1mgmodule-2.0[0m found: [1;32mYES[0m [36m2.72.2[0m
Run-time dependency [1mlibfprint-2[0m found: [1;32mYES[0m [36m1.90.7+git20210222+tod1[0m
Run-time dependency [1mpolkit-gobject-1[0m found: [1;32mYES[0m [36m0.120[0m
Run-time dependency [1mdbus-1[0m found: [1;32mYES[0m [36m1.14.0[0m
Run-time dependency [1mlibsystemd[0m found: [1;32mYES[0m [36m250[0m
Has header "[1msecurity/pam_modules.h[0m" : [1;32mYES[0m 
Library [1mpam[0m found: [1;32mYES[0m
Program [1mpod2man[0m found: [1;32mYES[0m (/nix/store/4xsci42xn5qaim4r8mwhfqz5x6xikjwg-perl-5.34.1/bin/pod2man)
Program [1mxsltproc[0m found: [1;32mYES[0m (/nix/store/j0fgdbqv61r082ixlp0s68kyzq61w03f-libxslt-1.1.35-bin/bin/xsltproc)
Run-time dependency [1msystemd[0m found: [1;32mYES[0m [36m250[0m
Run-time dependency [1mpam_wrapper[0m found: [1;32mYES[0m [36m1.1.3[0m
Program [1mxmllint[0m found: [1;31mNO[0m
Program [1mpython3[0m found: [1;32mYES[0m (/nix/store/i6svmmq24wl4i10dx0m8blrpl3m3fq4b-python3-3.10.5/bin/python3)
[1;33mWARNING:[0m You should add the boolean check kwarg to the run_command call.
         It currently defaults to false,
         but it will default to true in future releases of meson.
         See also: https://github.com/mesonbuild/meson/issues/9300
Configuring [1mconfig.h[0m using configuration
Program [1mbash[0m found: [1;32mYES[0m (/nix/store/j9rc786ylq8cid4zgcn6idknilkbd4ax-bash-5.1-p16/bin/bash)
Program [1mgdbus-codegen[0m found: [1;32mYES[0m (/nix/store/bzb3nqkb6lmp49f4w49gx8pmxazy7rd1-glib-2.72.2-dev/bin/gdbus-codegen)
Found pkg-config: [1m/nix/store/r2d2ndspymv19dxm1s4nqqjrqkwhzpcp-pkg-config-wrapper-0.29.2/bin/pkg-config[0m (0.29.2)
Program [1mpatch[0m found: [1;32mYES[0m (/nix/store/mfabz5ca7wvfvcrxvn33g8hm5fa3j444-patch-2.7.6/bin/patch)
Program [1mglib-mkenums[0m found: [1;32mYES[0m (/nix/store/bzb3nqkb6lmp49f4w49gx8pmxazy7rd1-glib-2.72.2-dev/bin/glib-mkenums)
Program [1mglib-mkenums[0m found: [1;32mYES[0m (/nix/store/bzb3nqkb6lmp49f4w49gx8pmxazy7rd1-glib-2.72.2-dev/bin/glib-mkenums)
Configuring [1mnet.reactivated.Fprint.service[0m using configuration
Configuring [1mfprintd.service[0m using configuration
Configuring [1mversion.xml[0m using configuration
Program [1mgtkdoc-scan[0m found: [1;32mYES[0m (/nix/store/yvhln2h2szc58grjprggbjp5xylya11i-gtk-doc-1.33.2/bin/gtkdoc-scan)
Program [1mgtkdoc-scangobj[0m found: [1;32mYES[0m (/nix/store/yvhln2h2szc58grjprggbjp5xylya11i-gtk-doc-1.33.2/bin/gtkdoc-scangobj)
Program [1mgtkdoc-mkdb[0m found: [1;32mYES[0m (/nix/store/yvhln2h2szc58grjprggbjp5xylya11i-gtk-doc-1.33.2/bin/gtkdoc-mkdb)
Program [1mgtkdoc-mkhtml[0m found: [1;32mYES[0m (/nix/store/yvhln2h2szc58grjprggbjp5xylya11i-gtk-doc-1.33.2/bin/gtkdoc-mkhtml)
Program [1mgtkdoc-fixxref[0m found: [1;32mYES[0m (/nix/store/yvhln2h2szc58grjprggbjp5xylya11i-gtk-doc-1.33.2/bin/gtkdoc-fixxref)
Configuring [1mfprintd-pam-test[0m using configuration
[1mMessage:[0m Found library pam_wrapper as /nix/store/060f0fzcqswvdnjiczp3lhpd0pnh3vgv-libpam-wrapper-1.1.3/lib/libpam_wrapper.so
Program [1munittest_inspector.py[0m found: [1;32mYES[0m (/build/source/tests/unittest_inspector.py)
Program [1mvalgrind[0m found: [1;31mNO[0m
Program [1mcheck-translations.sh[0m found: [1;32mYES[0m (/build/source/po/check-translations.sh)
[1mMessage:[0m 
System paths:
  prefix: /nix/store/x4fm5gh19fy0pif44vd167hpa2q271j7-fprintd-tod-1.90.9
  fprintd daemon directory: /nix/store/x4fm5gh19fy0pif44vd167hpa2q271j7-fprintd-tod-1.90.9/libexec
  fprintd modules directory: /nix/store/x4fm5gh19fy0pif44vd167hpa2q271j7-fprintd-tod-1.90.9/lib/fprintd/modules
  fprintd prints storage directory: /nix/store/x4fm5gh19fy0pif44vd167hpa2q271j7-fprintd-tod-1.90.9/var/lib/fprint
  DBus configuration directory: /nix/store/x4fm5gh19fy0pif44vd167hpa2q271j7-fprintd-tod-1.90.9/share/dbus-1/system.d
  DBus service directory: /nix/store/x4fm5gh19fy0pif44vd167hpa2q271j7-fprintd-tod-1.90.9/share/dbus-1/system-services
  DBus interfaces directory: /nix/store/x4fm5gh19fy0pif44vd167hpa2q271j7-fprintd-tod-1.90.9/share/dbus-1/interfaces
  Polkit policy directory: /nix/store/x4fm5gh19fy0pif44vd167hpa2q271j7-fprintd-tod-1.90.9/share/polkit-1/actions
  Systemd service directory: /nix/store/x4fm5gh19fy0pif44vd167hpa2q271j7-fprintd-tod-1.90.9/lib/systemd/system
  PAM module directory: /nix/store/x4fm5gh19fy0pif44vd167hpa2q271j7-fprintd-tod-1.90.9/lib/security

Optional features:

  PAM module: true
  Manuals: true
  GTK Doc: true
  XML Linter false

Test setup:

  With address sanitizer: false

Build targets in project: [1m95[0m
[1mNOTICE:[0m Future-deprecated features used:
 * 0.56.0: {'meson.build_root', 'Dependency.get_pkgconfig_variable', 'meson.source_root'}

fprintd [36m1.90.9[0m

  [1mUser defined options[0m
    auto_features          : enabled
    bindir                 : /nix/store/x4fm5gh19fy0pif44vd167hpa2q271j7-fprintd-tod-1.90.9/bin
    buildtype              : plain
    includedir             : /nix/store/x4fm5gh19fy0pif44vd167hpa2q271j7-fprintd-tod-1.90.9/include
    infodir                : /nix/store/x4fm5gh19fy0pif44vd167hpa2q271j7-fprintd-tod-1.90.9/share/info
    libdir                 : /nix/store/x4fm5gh19fy0pif44vd167hpa2q271j7-fprintd-tod-1.90.9/lib
    libexecdir             : /nix/store/x4fm5gh19fy0pif44vd167hpa2q271j7-fprintd-tod-1.90.9/libexec
    localedir              : /nix/store/x4fm5gh19fy0pif44vd167hpa2q271j7-fprintd-tod-1.90.9/share/locale
    mandir                 : /nix/store/x4fm5gh19fy0pif44vd167hpa2q271j7-fprintd-tod-1.90.9/share/man
    prefix                 : /nix/store/x4fm5gh19fy0pif44vd167hpa2q271j7-fprintd-tod-1.90.9
    sbindir                : /nix/store/x4fm5gh19fy0pif44vd167hpa2q271j7-fprintd-tod-1.90.9/sbin
    sysconfdir             : /nix/store/x4fm5gh19fy0pif44vd167hpa2q271j7-fprintd-tod-1.90.9/etc
    wrap_mode              : nodownload
    dbus_service_dir       : /nix/store/x4fm5gh19fy0pif44vd167hpa2q271j7-fprintd-tod-1.90.9/share/dbus-1/system-services
    gtk_doc                : true
    pam_modules_dir        : /nix/store/x4fm5gh19fy0pif44vd167hpa2q271j7-fprintd-tod-1.90.9/lib/security
    systemd_system_unit_dir: /nix/store/x4fm5gh19fy0pif44vd167hpa2q271j7-fprintd-tod-1.90.9/lib/systemd/system

Found ninja-1.10.2 at /nix/store/pd7yj1jlwg2yqgzmsr1p6qwhvasm4m1x-ninja-1.10.2/bin/ninja
meson: enabled parallel building
@nix { "action": "setPhase", "phase": "buildPhase" }
building
build flags: -j36 -l36
[1/107] Generating po/ar/LC_MESSAGES/fprintd-ar.mo with a custom command
[2/107] Generating po/as/LC_MESSAGES/fprintd-as.mo with a custom command
[3/107] Generating po/ast/LC_MESSAGES/fprintd-ast.mo with a custom command
[4/107] Generating po/az/LC_MESSAGES/fprintd-az.mo with a custom command
[5/107] Generating po/be/LC_MESSAGES/fprintd-be.mo with a custom command
[6/107] Generating po/bg/LC_MESSAGES/fprintd-bg.mo with a custom command
[7/107] Generating po/bn_IN/LC_MESSAGES/fprintd-bn_IN.mo with a custom command
[8/107] Generating po/ca/LC_MESSAGES/fprintd-ca.mo with a custom command
[9/107] Generating po/ca@valencia/LC_MESSAGES/fprintd-ca@valencia.mo with a custom command
[10/107] Generating po/cs/LC_MESSAGES/fprintd-cs.mo with a custom command
[11/107] Generating po/cy/LC_MESSAGES/fprintd-cy.mo with a custom command
[12/107] Generating po/da/LC_MESSAGES/fprintd-da.mo with a custom command
[13/107] Generating po/de/LC_MESSAGES/fprintd-de.mo with a custom command
[14/107] Generating po/el/LC_MESSAGES/fprintd-el.mo with a custom command
[15/107] Generating po/es/LC_MESSAGES/fprintd-es.mo with a custom command
[16/107] Generating po/en_GB/LC_MESSAGES/fprintd-en_GB.mo with a custom command
[17/107] Generating po/eo/LC_MESSAGES/fprintd-eo.mo with a custom command
[18/107] Generating po/et/LC_MESSAGES/fprintd-et.mo with a custom command
[19/107] Generating po/eu/LC_MESSAGES/fprintd-eu.mo with a custom command
[20/107] Generating po/fa/LC_MESSAGES/fprintd-fa.mo with a custom command
[21/107] Generating po/fo/LC_MESSAGES/fprintd-fo.mo with a custom command
[22/107] Generating po/ga/LC_MESSAGES/fprintd-ga.mo with a custom command
[23/107] Generating po/he/LC_MESSAGES/fprintd-he.mo with a custom command
[24/107] Generating po/hr/LC_MESSAGES/fprintd-hr.mo with a custom command
[25/107] Generating po/fi/LC_MESSAGES/fprintd-fi.mo with a custom command
[26/107] Generating po/fr/LC_MESSAGES/fprintd-fr.mo with a custom command
[27/107] Generating po/fur/LC_MESSAGES/fprintd-fur.mo with a custom command
[28/107] Generating po/gl/LC_MESSAGES/fprintd-gl.mo with a custom command
[29/107] Generating po/gu/LC_MESSAGES/fprintd-gu.mo with a custom command
[30/107] Generating po/hi/LC_MESSAGES/fprintd-hi.mo with a custom command
[31/107] Generating po/hu/LC_MESSAGES/fprintd-hu.mo with a custom command
[32/107] Generating po/lt/LC_MESSAGES/fprintd-lt.mo with a custom command
[33/107] Generating po/lv/LC_MESSAGES/fprintd-lv.mo with a custom command
[34/107] Generating po/ia/LC_MESSAGES/fprintd-ia.mo with a custom command
[35/107] Generating po/id/LC_MESSAGES/fprintd-id.mo with a custom command
[36/107] Generating po/it/LC_MESSAGES/fprintd-it.mo with a custom command
[37/107] Generating po/ja/LC_MESSAGES/fprintd-ja.mo with a custom command
[38/107] Generating po/ka/LC_MESSAGES/fprintd-ka.mo with a custom command
[39/107] Generating po/kk/LC_MESSAGES/fprintd-kk.mo with a custom command
[40/107] Generating po/kn/LC_MESSAGES/fprintd-kn.mo with a custom command
[41/107] Generating po/ko/LC_MESSAGES/fprintd-ko.mo with a custom command
[42/107] Generating po/ml/LC_MESSAGES/fprintd-ml.mo with a custom command
[43/107] Generating po/mr/LC_MESSAGES/fprintd-mr.mo with a custom command
[44/107] Generating po/ms/LC_MESSAGES/fprintd-ms.mo with a custom command
[45/107] Generating po/nb/LC_MESSAGES/fprintd-nb.mo with a custom command
[46/107] Generating po/nl/LC_MESSAGES/fprintd-nl.mo with a custom command
[47/107] Generating po/nn/LC_MESSAGES/fprintd-nn.mo with a custom command
[48/107] Generating po/oc/LC_MESSAGES/fprintd-oc.mo with a custom command
[49/107] Generating po/pa/LC_MESSAGES/fprintd-pa.mo with a custom command
[50/107] Generating po/pl/LC_MESSAGES/fprintd-pl.mo with a custom command
[51/107] Generating po/pt/LC_MESSAGES/fprintd-pt.mo with a custom command
[52/107] Generating po/ru/LC_MESSAGES/fprintd-ru.mo with a custom command
[53/107] Generating po/or/LC_MESSAGES/fprintd-or.mo with a custom command
[54/107] Generating po/pt_BR/LC_MESSAGES/fprintd-pt_BR.mo with a custom command
[55/107] Generating po/ro/LC_MESSAGES/fprintd-ro.mo with a custom command
[56/107] Generating po/sq/LC_MESSAGES/fprintd-sq.mo with a custom command
[57/107] Generating po/sl/LC_MESSAGES/fprintd-sl.mo with a custom command
[58/107] Generating po/sv/LC_MESSAGES/fprintd-sv.mo with a custom command
[59/107] Generating po/wa/LC_MESSAGES/fprintd-wa.mo with a custom command
[60/107] Generating po/sr@latin/LC_MESSAGES/fprintd-sr@latin.mo with a custom command
[61/107] Generating po/sk/LC_MESSAGES/fprintd-sk.mo with a custom command
[62/107] Generating po/sr/LC_MESSAGES/fprintd-sr.mo with a custom command
[63/107] Generating po/ta/LC_MESSAGES/fprintd-ta.mo with a custom command
[64/107] Generating po/uk/LC_MESSAGES/fprintd-uk.mo with a custom command
[65/107] Generating po/vi/LC_MESSAGES/fprintd-vi.mo with a custom command
[66/107] Generating po/th/LC_MESSAGES/fprintd-th.mo with a custom command
[67/107] Generating po/zh_CN/LC_MESSAGES/fprintd-zh_CN.mo with a custom command
[68/107] Generating po/te/LC_MESSAGES/fprintd-te.mo with a custom command
[69/107] Generating po/tr/LC_MESSAGES/fprintd-tr.mo with a custom command
[70/107] Generating po/zh_TW/LC_MESSAGES/fprintd-zh_TW.mo with a custom command
[71/107] Generating po/zh_HK/LC_MESSAGES/fprintd-zh_HK.mo with a custom command
[72/107] Generating data/man_fprintd.1 with a custom command
[73/107] Generating data/man_pam_fprintd.8 with a custom command
[74/107] Generating src/fprintd-dbus.h with a custom command
[75/107] Generating src/fprintd-dbus.c with a custom command
[76/107] Generating src/fprintd-dbus-interactive with a custom command
patching file src/fprintd-dbus-interactive.c (read from src/fprintd-dbus.c)
[77/107] Compiling C object pam/pam_fprintd.so.p/pam_fprintd.c.o
[78/107] Compiling C object utils/fprintd-list.p/list.c.o
[79/107] Generating doc/dbus/docbook_xml_header with a custom command (wrapped by meson because command contains newlines, to capture output)
[80/107] Compiling C object utils/fprintd-delete.p/delete.c.o
[81/107] Linking target pam/pam_fprintd.so
[82/107] Generating tests/pam/services/pam_test_service_file with a custom command
[83/107] Compiling C object utils/fprintd-verify.p/verify.c.o
[84/107] Compiling C object utils/fprintd-enroll.p/enroll.c.o
[85/107] Generating src/fprintd-enums.c with a custom command (wrapped by meson because command contains newlines, to capture output)
[86/107] Generating data/net.reactivated.fprint.device.policy with a custom command
[87/107] Generating src/fprintd-enums.h with a custom command (wrapped by meson because command contains newlines, to capture output)
[88/107] Compiling C object src/fprintd.p/meson-generated_.._fprintd-enums.c.o
[89/107] Compiling C object src/libfprintd-private.a.p/meson-generated_.._fprintd-enums.c.o
[90/107] Generating doc/dbus/net.reactivated.Fprint.Device_ref with a custom command (wrapped by meson to capture output)
[91/107] Compiling C object src/fprintd.p/main.c.o
[92/107] Generating doc/dbus/net.reactivated.Fprint.Manager_ref with a custom command (wrapped by meson to capture output)
[93/107] Compiling C object src/fprintd.p/file_storage.c.o
[94/107] Compiling C object src/libfprintd-private.a.p/manager.c.o
[95/107] Compiling C object utils/fprintd-delete.p/meson-generated_.._.._src_fprintd-dbus-interactive.c.o
[96/107] Compiling C object utils/fprintd-verify.p/meson-generated_.._.._src_fprintd-dbus-interactive.c.o
[97/107] Compiling C object utils/fprintd-enroll.p/meson-generated_.._.._src_fprintd-dbus-interactive.c.o
[98/107] Compiling C object utils/fprintd-list.p/meson-generated_.._.._src_fprintd-dbus-interactive.c.o
[99/107] Compiling C object src/libfprintd-private.a.p/device.c.o
[100/107] Compiling C object src/fprintd.p/meson-generated_.._fprintd-dbus-interactive.c.o
[101/107] Compiling C object src/libfprintd-private.a.p/meson-generated_.._fprintd-dbus-interactive.c.o
[102/107] Linking static target src/libfprintd-private.a
[103/107] Linking target utils/fprintd-list
[104/107] Linking target utils/fprintd-enroll
[105/107] Linking target src/fprintd
[106/107] Linking target utils/fprintd-delete
[107/107] Linking target utils/fprintd-verify
@nix { "action": "setPhase", "phase": "checkPhase" }
running tests
check flags: -j36 -l36 test
[1/2] Generating tests/pam/services/pam_test_service_file with a custom command
[1/2] Running all tests.
  1/177 fprintd:daemon+fprintd+FPrintdManagerPreStartTests / FPrintdManagerPreStartTests.test_manager_get_no_default_device                                        OK              0.31s
  2/177 fprintd:daemon+fprintd+FPrintdManagerPreStartTests / FPrintdManagerPreStartTests.test_manager_get_devices_on_name_appeared                                 OK              0.33s
  3/177 fprintd:daemon+fprintd+FPrintdManagerPreStartTests / FPrintdManagerPreStartTests.test_manager_get_no_devices                                               OK              0.34s
  4/177 fprintd:daemon+fprintd+FPrindConcurrentPolkitRequestsTest / FPrindConcurrentPolkitRequestsTest.test_hanging_claim_does_not_block_empty_list                OK              0.52s
  5/177 fprintd:daemon+fprintd+FPrindConcurrentPolkitRequestsTest / FPrindConcurrentPolkitRequestsTest.test_hanging_claim_does_not_block_new_release               OK              0.55s
  6/177 fprintd:daemon+fprintd+FPrintdUtilsTest / FPrintdUtilsTest.test_already_claimed_other_user_delete_enrolled_fingers                                         OK              0.54s
  7/177 fprintd:daemon+fprintd+FPrintdManagerTests / FPrintdManagerTests.test_manager_get_default_device                                                           OK              0.57s
  8/177 fprintd:daemon+fprintd+FPrintdManagerTests / FPrintdManagerTests.test_manager_get_devices                                                                  OK              0.59s
  9/177 fprintd:daemon+fprintd+FPrintdUtilsTest / FPrintdUtilsTest.test_already_claimed_same_user_delete_enrolled_fingers                                          OK              0.61s
 10/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceClaimedTest / FPrintdVirtualDeviceClaimedTest.test_always_allowed_enroll_stop                                   OK              0.77s
 11/177 fprintd:daemon+fprintd+FPrindConcurrentPolkitRequestsTest / FPrindConcurrentPolkitRequestsTest.test_hanging_claim_does_not_block_list                      OK              0.88s
 12/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceClaimedTest / FPrintdVirtualDeviceClaimedTest.test_busy_device_release_on_enroll                                OK              0.79s
 13/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceClaimedTest / FPrintdVirtualDeviceClaimedTest.test_enroll_start_from_other_client                               OK              0.77s
 14/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceClaimedTest / FPrintdVirtualDeviceClaimedTest.test_delete_enrolled_fingers_from_other_client                    OK              0.79s
 15/177 fprintd:daemon+fprintd+FPrindConcurrentPolkitRequestsTest / FPrindConcurrentPolkitRequestsTest.test_hanging_claim_can_proceed_when_released                OK              0.94s
 16/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceClaimedTest / FPrintdVirtualDeviceClaimedTest.test_enroll_stop_not_started                                      OK              0.75s
 17/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceClaimedTest / FPrintdVirtualDeviceClaimedTest.test_always_allowed_verify_stop                                   OK              0.89s
 18/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceClaimedTest / FPrintdVirtualDeviceClaimedTest.test_enroll_stop_cancels                                          OK              0.88s
 19/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceClaimedTest / FPrintdVirtualDeviceClaimedTest.test_enroll_invalid_storage_dir                                   OK              0.91s
 20/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceClaimedTest / FPrintdVirtualDeviceClaimedTest.test_busy_device_release_on_verify                                OK              0.94s
 21/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceClaimedTest / FPrintdVirtualDeviceClaimedTest.test_release_from_other_client                                    OK              0.83s
 22/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceClaimedTest / FPrintdVirtualDeviceClaimedTest.test_busy_device_release_on_verify_finger                         OK              0.94s
 23/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceClaimedTest / FPrintdVirtualDeviceClaimedTest.test_unallowed_verify_start                                       OK              0.81s
 24/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceClaimedTest / FPrintdVirtualDeviceClaimedTest.test_enroll_delete2                                               OK              0.95s
 25/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceClaimedTest / FPrintdVirtualDeviceClaimedTest.test_unallowed_list_enrolled_fingers                              OK              0.91s
 26/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceClaimedTest / FPrintdVirtualDeviceClaimedTest.test_unallowed_list_enrolled_fingers_current_user                 OK              0.93s
 27/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceClaimedTest / FPrintdVirtualDeviceClaimedTest.test_unallowed_delete_enrolled_fingers2                           OK              0.96s
 28/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceClaimedTest / FPrintdVirtualDeviceClaimedTest.test_unallowed_enroll_start                                       OK              0.96s
 29/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceClaimedTest / FPrintdVirtualDeviceClaimedTest.test_unallowed_delete_enrolled_fingers                            OK              0.98s
 30/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceClaimedTest / FPrintdVirtualDeviceClaimedTest.test_list_enrolled_fingers_current_user                           OK              1.00s
 31/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceClaimedTest / FPrintdVirtualDeviceClaimedTest.test_verify_start_finger_from_other_client                        OK              0.72s
 32/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceClaimedTest / FPrintdVirtualDeviceClaimedTest.test_verify_finger_not_enrolled                                   OK              0.80s
 33/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceClaimedTest / FPrintdVirtualDeviceClaimedTest.test_verify_finger_no_match                                       OK              0.96s
 34/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceClaimedTest / FPrintdVirtualDeviceClaimedTest.test_verify_finger_stop_cancels                                   OK              0.91s
 35/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceClaimedTest / FPrintdVirtualDeviceClaimedTest.test_verify_invalid_storage_dir                                   OK              0.90s
 36/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceClaimedTest / FPrintdVirtualDeviceClaimedTest.test_verify_start_from_other_client                               OK              0.75s
 37/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceClaimedTest / FPrintdVirtualDeviceClaimedTest.test_verify_stop_not_started                                      OK              0.73s
 38/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceClaimedTest / FPrintdVirtualDeviceClaimedTest.test_verify_with_no_enrolled_prints                               OK              0.72s
 39/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceClaimedTest / FPrintdVirtualDeviceClaimedTest.test_wrong_finger_enroll_start                                    OK              0.72s
 40/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceEnrollTests / FPrintdVirtualDeviceEnrollTests.test_enroll_error_busy                                            OK              0.73s
 41/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceClaimedTest / FPrintdVirtualDeviceClaimedTest.test_verify_stop_cancels                                          OK              0.88s
 42/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceEnrollTests / FPrintdVirtualDeviceEnrollTests.test_enroll_error_already_open                                    OK              0.78s
 43/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceEnrollTests / FPrintdVirtualDeviceEnrollTests.test_enroll_error_not_supported                                   OK              0.73s
 44/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceEnrollTests / FPrintdVirtualDeviceEnrollTests.test_enroll_error_data_full                                       OK              0.78s
 45/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceEnrollTests / FPrintdVirtualDeviceEnrollTests.test_enroll_error_data_invalid                                    OK              0.78s
 46/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceEnrollTests / FPrintdVirtualDeviceEnrollTests.test_enroll_retry_center_finger                                   OK              0.64s
 47/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceEnrollTests / FPrintdVirtualDeviceEnrollTests.test_enroll_error_data_not_found                                  OK              0.79s
 48/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceEnrollTests / FPrintdVirtualDeviceEnrollTests.test_enroll_error_general                                         OK              0.79s
 49/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceEnrollTests / FPrintdVirtualDeviceEnrollTests.test_enroll_error_not_open                                        OK              0.79s
 50/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceClaimedTest / FPrintdVirtualDeviceClaimedTest.test_verify_wrong_finger_no_match                                 OK              0.96s
 51/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceEnrollTests / FPrintdVirtualDeviceEnrollTests.test_enroll_error_proto                                           OK              0.78s
 52/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceEnrollTests / FPrintdVirtualDeviceEnrollTests.test_enroll_retry_remove_finger                                   OK              0.74s
 53/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceEnrollTests / FPrintdVirtualDeviceEnrollTests.test_enroll_start_during_enroll                                   OK              0.74s
 54/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceEnrollTests / FPrintdVirtualDeviceEnrollTests.test_enroll_retry_too_short                                       OK              0.75s
 55/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceEnrollTests / FPrintdVirtualDeviceEnrollTests.test_enroll_retry_general                                         OK              0.78s
 56/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceEnrollTests / FPrintdVirtualDeviceEnrollTests.test_verify_stop_during_enroll                                    OK              0.62s
 57/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceEnrollTests / FPrintdVirtualDeviceEnrollTests.test_enroll_stop_from_other_client                                OK              0.72s
 58/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceEnrollTests / FPrintdVirtualDeviceEnrollTests.test_verify_start_during_enroll                                   OK              0.85s
 59/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceIdentificationTests / FPrintdVirtualDeviceIdentificationTests.test_enroll_stop_during_verify                    OK              0.85s
 60/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceIdentificationTests / FPrintdVirtualDeviceIdentificationTests.test_enroll_start_during_verify                   OK              0.87s
 61/177 fprintd:daemon+fprintd+FPrindConcurrentPolkitRequestsTest / FPrindConcurrentPolkitRequestsTest.test_hanging_claim_does_not_block_verification              OK              2.40s
 62/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceIdentificationTests / FPrintdVirtualDeviceIdentificationTests.test_verify_error_already_open                    OK              0.84s
 63/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceClaimedTest / FPrintdVirtualDeviceClaimedTest.test_enroll_verify_list_delete                                    OK              2.31s
 64/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceClaimedTest / FPrintdVirtualDeviceClaimedTest.test_verify_any_finger_no_match                                   OK              2.17s
 65/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceIdentificationTests / FPrintdVirtualDeviceIdentificationTests.test_verify_error_busy                            OK              0.91s
 66/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceIdentificationTests / FPrintdVirtualDeviceIdentificationTests.test_verify_error_data_full                       OK              0.86s
 67/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceIdentificationTests / FPrintdVirtualDeviceIdentificationTests.test_verify_error_data_invalid                    OK              0.86s
 68/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceIdentificationTests / FPrintdVirtualDeviceIdentificationTests.test_verify_error_data_not_found                  OK              0.87s
 69/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceIdentificationTests / FPrintdVirtualDeviceIdentificationTests.test_verify_error_not_supported                   OK              0.85s
 70/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceIdentificationTests / FPrintdVirtualDeviceIdentificationTests.test_verify_error_general                         OK              0.89s
 71/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceIdentificationTests / FPrintdVirtualDeviceIdentificationTests.test_verify_error_not_open                        OK              0.89s
 72/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceTest / FPrintdVirtualDeviceTest.test_allowed_claim_release_verify                                               OK              0.62s
 73/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceIdentificationTests / FPrintdVirtualDeviceIdentificationTests.test_verify_error_proto                           OK              0.91s
 74/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceIdentificationTests / FPrintdVirtualDeviceIdentificationTests.test_verify_retry_center_finger                   OK              0.91s
 75/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceIdentificationTests / FPrintdVirtualDeviceIdentificationTests.test_verify_start_during_verify                   OK              0.81s
 76/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceClaimedTest / FPrintdVirtualDeviceClaimedTest.test_verify_finger_no_match_restart                               OK              2.21s
 77/177 fprintd:daemon+fprintd+FPrindConcurrentPolkitRequestsTest / FPrindConcurrentPolkitRequestsTest.test_hanging_claim_does_not_block_new_claim                 OK              2.78s
 78/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceTest / FPrintdVirtualDeviceTest.test_allowed_claim_release_enroll                                               OK              0.80s
 79/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceTest / FPrintdVirtualDeviceTest.test_allowed_list_enrolled_fingers_current_user                                 OK              0.67s
 80/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceIdentificationTests / FPrintdVirtualDeviceIdentificationTests.test_verify_retry_remove_finger                   OK              0.90s
 81/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceIdentificationTests / FPrintdVirtualDeviceIdentificationTests.test_verify_retry_general                         OK              0.97s
 82/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceIdentificationTests / FPrintdVirtualDeviceIdentificationTests.test_verify_stop_from_other_client                OK              0.88s
 83/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceIdentificationTests / FPrintdVirtualDeviceIdentificationTests.test_verify_retry_too_short                       OK              0.91s
 84/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceTest / FPrintdVirtualDeviceTest.test_allowed_list_enrolled_fingers_empty_user                                   OK              0.68s
 85/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceTest / FPrintdVirtualDeviceTest.test_claim_device_open_fail                                                     OK              0.55s
 86/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceTest / FPrintdVirtualDeviceTest.test_allowed_claim_current_user                                                 OK              1.00s
 87/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceTest / FPrintdVirtualDeviceTest.test_enroll_stages_property                                                     OK              0.52s
 88/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceClaimedTest / FPrintdVirtualDeviceClaimedTest.test_verify_finger_match                                          OK              2.74s
 89/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceTest / FPrintdVirtualDeviceTest.test_always_allowed_release                                                     OK              0.73s
 90/177 fprintd:daemon+fprintd+FPrintdUtilsTest / FPrintdUtilsTest.test_vanished_client_operation_is_cancelled                                                     OK              3.07s
 91/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceTest / FPrintdVirtualDeviceTest.test_name_property                                                              OK              0.51s
 92/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceTest / FPrintdVirtualDeviceTest.test_scan_type                                                                  OK              0.53s
 93/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceTest / FPrintdVirtualDeviceTest.test_unallowed_claim                                                            OK              0.53s
 94/177 fprintd:daemon+fprintd+FPrindConcurrentPolkitRequestsTest / FPrindConcurrentPolkitRequestsTest.test_hanging_claim_does_not_block_new_claim_external_client OK              3.25s
 95/177 fprintd:daemon+fprintd+FPrindConcurrentPolkitRequestsTest / FPrindConcurrentPolkitRequestsTest.test_hanging_claim_enroll_does_not_block_new_claim          OK              3.25s
 96/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceTest / FPrintdVirtualDeviceTest.test_unallowed_claim_current_user                                               OK              0.56s
 97/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceTest / FPrintdVirtualDeviceTest.test_unclaimed_enroll_start                                                     OK              0.54s
 98/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceTest / FPrintdVirtualDeviceTest.test_unclaimed_enroll_stop                                                      OK              0.53s
 99/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceTest / FPrintdVirtualDeviceTest.test_unclaimed_list_enrolled_fingers                                            OK              0.52s
100/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceTest / FPrintdVirtualDeviceTest.test_unclaimed_delete_enrolled_fingers2                                         OK              0.57s
101/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceTest / FPrintdVirtualDeviceTest.test_multiple_claims                                                            OK              0.74s
102/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceTest / FPrintdVirtualDeviceTest.test_unclaimed_delete_enrolled_fingers                                          OK              0.60s
103/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceTest / FPrintdVirtualDeviceTest.test_unallowed_verify_with_enroll_claim                                         OK              0.64s
104/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceTest / FPrintdVirtualDeviceTest.test_unclaimed_release                                                          OK              0.58s
105/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceTest / FPrintdVirtualDeviceTest.test_removal_during_enroll                                                      OK              0.75s
106/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceTest / FPrintdVirtualDeviceTest.test_unallowed_delete2_with_verify_claim                                        OK              0.70s
107/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceTest / FPrintdVirtualDeviceTest.test_unallowed_delete_with_verify_claim                                         OK              0.70s
108/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceTest / FPrintdVirtualDeviceTest.test_unclaimed_verify_start                                                     OK              0.53s
109/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceTest / FPrintdVirtualDeviceTest.test_unallowed_enroll_with_verify_claim                                         OK              0.70s
110/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceTest / FPrintdVirtualDeviceTest.test_unclaimed_verify_stop                                                      OK              0.53s
111/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceClaimedTest / FPrintdVirtualDeviceClaimedTest.test_verify_wrong_finger_match                                    OK              2.70s
112/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceClaimedTest / FPrintdVirtualDeviceClaimedTest.test_verify_any_finger_match                                      OK              3.33s
113/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceIdentificationTests / FPrintdVirtualDeviceIdentificationTests.test_verify_retry_general_restarted               OK              1.95s
114/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceIdentificationTests / FPrintdVirtualDeviceIdentificationTests.test_multiple_verify_cancelled                    OK              2.22s
115/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceIdentificationTests / FPrintdVirtualDeviceIdentificationTests.test_multiple_verify                              OK              2.30s
116/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceTest / FPrintdVirtualDeviceTest.test_claim_disconnect                                                           OK              1.51s
117/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceVerificationTests / FPrintdVirtualDeviceVerificationTests.test_enroll_start_during_verify                       OK              0.84s
118/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceVerificationTests / FPrintdVirtualDeviceVerificationTests.test_enroll_stop_during_verify                        OK              0.88s
119/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceVerificationTests / FPrintdVirtualDeviceVerificationTests.test_verify_error_data_invalid                        OK              0.86s
120/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceVerificationTests / FPrintdVirtualDeviceVerificationTests.test_verify_error_busy                                OK              0.89s
121/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceVerificationTests / FPrintdVirtualDeviceVerificationTests.test_verify_error_data_full                           OK              0.89s
122/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceVerificationTests / FPrintdVirtualDeviceVerificationTests.test_verify_error_already_open                        OK              0.93s
123/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceTest / FPrintdVirtualDeviceTest.test_enroll_running_disconnect                                                  OK              1.64s
124/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceVerificationTests / FPrintdVirtualDeviceVerificationTests.test_verify_error_data_not_found                      OK              0.90s
125/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceVerificationTests / FPrintdVirtualDeviceVerificationTests.test_verify_error_not_supported                       OK              0.86s
126/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceVerificationTests / FPrintdVirtualDeviceVerificationTests.test_verify_error_not_open                            OK              0.88s
127/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceVerificationTests / FPrintdVirtualDeviceVerificationTests.test_verify_retry_general                             OK              0.85s
128/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceVerificationTests / FPrintdVirtualDeviceVerificationTests.test_verify_error_general                             OK              0.91s
129/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceVerificationTests / FPrintdVirtualDeviceVerificationTests.test_verify_retry_too_short                           OK              0.84s
130/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceVerificationTests / FPrintdVirtualDeviceVerificationTests.test_verify_retry_center_finger                       OK              0.90s
131/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceVerificationTests / FPrintdVirtualDeviceVerificationTests.test_verify_error_proto                               OK              0.91s
132/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceVerificationTests / FPrintdVirtualDeviceVerificationTests.test_verify_retry_remove_finger                       OK              0.85s
133/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceTest / FPrintdVirtualDeviceTest.test_enroll_done_disconnect                                                     OK              1.79s
134/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceTest / FPrintdVirtualDeviceTest.test_claim_from_other_client_is_released_when_vanished                          OK              1.86s
135/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceVerificationTests / FPrintdVirtualDeviceVerificationTests.test_verify_stop_from_other_client                    OK              0.87s
136/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceVerificationTests / FPrintdVirtualDeviceVerificationTests.test_verify_start_during_verify                       OK              0.89s
137/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceTest / FPrintdVirtualDeviceTest.test_identify_running_disconnect                                                OK              1.77s
138/177 fprintd:+test_fprintd_utils+TestFprintdUtils / TestFprintdUtils.test_fprintd_enroll                                                                        OK              1.06s
139/177 fprintd:+test_fprintd_utils+TestFprintdUtilsNoDeviceTests / TestFprintdUtilsNoDeviceTests.test_fprintd_enroll                                              OK              0.90s
140/177 fprintd:+test_fprintd_utils+TestFprintdUtilsNoDeviceTests / TestFprintdUtilsNoDeviceTests.test_fprintd_delete                                              OK              1.01s
141/177 fprintd:+test_fprintd_utils+TestFprintdUtilsNoDeviceTests / TestFprintdUtilsNoDeviceTests.test_fprintd_verify                                              OK              0.91s
142/177 fprintd:+test_fprintd_utils+TestFprintdUtilsNoDeviceTests / TestFprintdUtilsNoDeviceTests.test_fprintd_list                                                OK              0.99s
143/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceTest / FPrintdVirtualDeviceTest.test_verify_running_disconnect                                                  OK              1.74s
144/177 fprintd:+test_fprintd_utils+TestFprintdUtilsVerify / TestFprintdUtilsVerify.test_fprintd_list_all_fingers                                                  OK              1.04s
145/177 fprintd:+test_fprintd_utils+TestFprintdUtils / TestFprintdUtils.test_fprintd_list                                                                          OK              1.57s
146/177 fprintd:+test_fprintd_utils+TestFprintdUtilsVerify / TestFprintdUtilsVerify.test_fprintd_verify_no_enrolled_fingers                                        OK              1.04s
147/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceVerificationTests / FPrintdVirtualDeviceVerificationTests.test_multiple_verify_cancelled                        OK              2.01s
148/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceVerificationTests / FPrintdVirtualDeviceVerificationTests.test_multiple_verify                                  OK              2.09s
149/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceVerificationTests / FPrintdVirtualDeviceVerificationTests.test_verify_retry_general_restarted                   OK              1.89s
150/177 fprintd:+test_fprintd_utils+TestFprintdUtilsVerify / TestFprintdUtilsVerify.test_fprintd_multiple_verify_fails                                             OK              1.54s
151/177 fprintd:+test_fprintd_utils+TestFprintdUtilsVerify / TestFprintdUtilsVerify.test_fprintd_verify                                                            OK              1.53s
152/177 fprintd:+test_fprintd_utils+TestFprintdUtils / TestFprintdUtils.test_fprintd_delete                                                                        OK              2.07s
153/177 fprintd:+test_fprintd_utils+TestFprintdUtilsVerify / TestFprintdUtilsVerify.test_fprintd_verify_any_finger_identification                                  OK              1.54s
154/177 fprintd:+test_fprintd_utils+TestFprintdUtilsVerify / TestFprintdUtilsVerify.test_fprintd_verify_any_finger_no_identification                               OK              1.53s
155/177 fprintd:+test_fprintd_utils+TestFprintdUtilsVerify / TestFprintdUtilsVerify.test_fprintd_verify_enrolled_fingers                                           OK              2.41s
156/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceTest / FPrintdVirtualDeviceTest.test_identify_done_disconnect                                                   OK              4.01s
157/177 fprintd:daemon+fprintd+FPrintdVirtualDeviceTest / FPrintdVirtualDeviceTest.test_verify_done_disconnect                                                     OK              3.88s
158/177 fprintd:+test_fprintd_utils+TestFprintdUtilsVerify / TestFprintdUtilsVerify.test_fprintd_verify_not_enrolled_fingers                                       OK              4.55s
159/177 fprintd:+test_fprintd_utils+TestFprintdUtilsVerify / TestFprintdUtilsVerify.test_fprintd_verify_script                                                     OK              5.53s
160/177 fprintd:PAM+test_pam_fprintd+TestPamFprintd / TestPamFprintd.test_pam_already_claimed                                                                      OK              0.47s
161/177 fprintd:PAM+test_pam_fprintd+TestPamFprintd / TestPamFprintd.test_pam_fprintd_auth                                                                         OK              0.34s
162/177 fprintd:PAM+test_pam_fprintd+TestPamFprintd / TestPamFprintd.test_pam_fprintd_blocks_unexpected_auth                                                       OK              0.94s
163/177 fprintd:PAM+test_pam_fprintd+TestPamFprintd / TestPamFprintd.test_pam_fprintd_blocks_unexpected_auth2                                                      OK              0.83s
164/177 fprintd:PAM+test_pam_fprintd+TestPamFprintd / TestPamFprintd.test_pam_fprintd_dual_reader_auth                                                             OK              0.31s
165/177 fprintd:PAM+test_pam_fprintd+TestPamFprintd / TestPamFprintd.test_pam_fprintd_failed_auth                                                                  OK              0.42s
166/177 fprintd:PAM+test_pam_fprintd+TestPamFprintd / TestPamFprintd.test_pam_fprintd_identify_error                                                               OK              0.46s
167/177 fprintd:PAM+test_pam_fprintd+TestPamFprintd / TestPamFprintd.test_pam_fprintd_identify_error2                                                              OK              0.37s
168/177 fprintd:PAM+test_pam_fprintd+TestPamFprintd / TestPamFprintd.test_pam_fprintd_identify_error3                                                              OK              0.39s
169/177 fprintd:PAM+test_pam_fprintd+TestPamFprintd / TestPamFprintd.test_pam_fprintd_last_try_auth                                                                OK              0.47s
170/177 fprintd:PAM+test_pam_fprintd+TestPamFprintd / TestPamFprintd.test_pam_fprintd_multi_reader_not_all_enrolled                                                OK              0.41s
171/177 fprintd:PAM+test_pam_fprintd+TestPamFprintd / TestPamFprintd.test_pam_fprintd_no_fingers                                                                   OK              0.36s
172/177 fprintd:PAM+test_pam_fprintd+TestPamFprintd / TestPamFprintd.test_pam_fprintd_no_fingers_while_verifying                                                   OK              0.40s
173/177 fprintd:PAM+test_pam_fprintd+TestPamFprintd / TestPamFprintd.test_pam_fprintd_retry                                                                        OK              0.47s
174/177 fprintd:PAM+test_pam_fprintd+TestPamFprintd / TestPamFprintd.test_pam_no_device                                                                            OK              0.34s
175/177 fprintd:PAM+test_pam_fprintd+TestPamFprintd / TestPamFprintd.test_pam_notices_fprintd_disappearing                                                         OK              0.45s
176/177 fprintd:PAM+test_pam_fprintd+TestPamFprintd / TestPamFprintd.test_pam_timeout                                                                              OK             10.46s
Exception in callback TestHarness._run_tests.<locals>.test_done(<Task finishe...r directory')>) at /nix/store/xn7qzd06y1xmpysvvv31vnynzx7p6hgc-meson-0.61.2/lib/python3.10/site-packages/mesonbuild/mtest.py:1853
handle: <Handle TestHarness._run_tests.<locals>.test_done(<Task finishe...r directory')>) at /nix/store/xn7qzd06y1xmpysvvv31vnynzx7p6hgc-meson-0.61.2/lib/python3.10/site-packages/mesonbuild/mtest.py:1853>
Traceback (most recent call last):
  File "/nix/store/i6svmmq24wl4i10dx0m8blrpl3m3fq4b-python3-3.10.5/lib/python3.10/asyncio/events.py", line 80, in _run
    self._context.run(self._callback, *self._args)
  File "/nix/store/xn7qzd06y1xmpysvvv31vnynzx7p6hgc-meson-0.61.2/lib/python3.10/site-packages/mesonbuild/mtest.py", line 1855, in test_done
    f.result()
  File "/nix/store/xn7qzd06y1xmpysvvv31vnynzx7p6hgc-meson-0.61.2/lib/python3.10/site-packages/mesonbuild/mtest.py", line 1850, in run_test
    res = await test.run(self)
  File "/nix/store/xn7qzd06y1xmpysvvv31vnynzx7p6hgc-meson-0.61.2/lib/python3.10/site-packages/mesonbuild/mtest.py", line 1394, in run
    await self._run_cmd(harness, cmd)
  File "/nix/store/xn7qzd06y1xmpysvvv31vnynzx7p6hgc-meson-0.61.2/lib/python3.10/site-packages/mesonbuild/mtest.py", line 1448, in _run_cmd
    p = await self._run_subprocess(cmd + extra_cmd,
  File "/nix/store/xn7qzd06y1xmpysvvv31vnynzx7p6hgc-meson-0.61.2/lib/python3.10/site-packages/mesonbuild/mtest.py", line 1422, in _run_subprocess
    p = await asyncio.create_subprocess_exec(*args,
  File "/nix/store/i6svmmq24wl4i10dx0m8blrpl3m3fq4b-python3-3.10.5/lib/python3.10/asyncio/subprocess.py", line 218, in create_subprocess_exec
    transport, protocol = await loop.subprocess_exec(
  File "/nix/store/i6svmmq24wl4i10dx0m8blrpl3m3fq4b-python3-3.10.5/lib/python3.10/asyncio/base_events.py", line 1667, in subprocess_exec
    transport = await self._make_subprocess_transport(
  File "/nix/store/i6svmmq24wl4i10dx0m8blrpl3m3fq4b-python3-3.10.5/lib/python3.10/asyncio/unix_events.py", line 207, in _make_subprocess_transport
    transp = _UnixSubprocessTransport(self, protocol, args, shell,
  File "/nix/store/i6svmmq24wl4i10dx0m8blrpl3m3fq4b-python3-3.10.5/lib/python3.10/asyncio/base_subprocess.py", line 36, in __init__
    self._start(args=args, shell=shell, stdin=stdin, stdout=stdout,
  File "/nix/store/i6svmmq24wl4i10dx0m8blrpl3m3fq4b-python3-3.10.5/lib/python3.10/asyncio/unix_events.py", line 799, in _start
    self._proc = subprocess.Popen(
  File "/nix/store/i6svmmq24wl4i10dx0m8blrpl3m3fq4b-python3-3.10.5/lib/python3.10/subprocess.py", line 969, in __init__
    self._execute_child(args, executable, preexec_fn, close_fds,
  File "/nix/store/i6svmmq24wl4i10dx0m8blrpl3m3fq4b-python3-3.10.5/lib/python3.10/subprocess.py", line 1845, in _execute_child
    raise child_exception_type(errno_num, err_msg, err_filename)
FileNotFoundError: [Errno 2] No such file or directory: '/build/source/po/check-translations.sh'
Traceback (most recent call last):
  File "/nix/store/xn7qzd06y1xmpysvvv31vnynzx7p6hgc-meson-0.61.2/lib/python3.10/site-packages/mesonbuild/mesonmain.py", line 146, in run
    return options.run_func(options)
  File "/nix/store/xn7qzd06y1xmpysvvv31vnynzx7p6hgc-meson-0.61.2/lib/python3.10/site-packages/mesonbuild/mtest.py", line 2011, in run
    return th.doit()
  File "/nix/store/xn7qzd06y1xmpysvvv31vnynzx7p6hgc-meson-0.61.2/lib/python3.10/site-packages/mesonbuild/mtest.py", line 1688, in doit
    self.run_tests(runners)
  File "/nix/store/xn7qzd06y1xmpysvvv31vnynzx7p6hgc-meson-0.61.2/lib/python3.10/site-packages/mesonbuild/mtest.py", line 1827, in run_tests
    loop.run_until_complete(self._run_tests(runners))
  File "/nix/store/i6svmmq24wl4i10dx0m8blrpl3m3fq4b-python3-3.10.5/lib/python3.10/asyncio/base_events.py", line 646, in run_until_complete
    return future.result()
  File "/nix/store/xn7qzd06y1xmpysvvv31vnynzx7p6hgc-meson-0.61.2/lib/python3.10/site-packages/mesonbuild/mtest.py", line 1924, in _run_tests
    await complete_all(futures)
  File "/nix/store/xn7qzd06y1xmpysvvv31vnynzx7p6hgc-meson-0.61.2/lib/python3.10/site-packages/mesonbuild/mtest.py", line 1194, in complete_all
    check_futures(done)
  File "/nix/store/xn7qzd06y1xmpysvvv31vnynzx7p6hgc-meson-0.61.2/lib/python3.10/site-packages/mesonbuild/mtest.py", line 1184, in check_futures
    f.result()
  File "/nix/store/i6svmmq24wl4i10dx0m8blrpl3m3fq4b-python3-3.10.5/lib/python3.10/asyncio/events.py", line 80, in _run
    self._context.run(self._callback, *self._args)
  File "/nix/store/xn7qzd06y1xmpysvvv31vnynzx7p6hgc-meson-0.61.2/lib/python3.10/site-packages/mesonbuild/mtest.py", line 1855, in test_done
    f.result()
  File "/nix/store/xn7qzd06y1xmpysvvv31vnynzx7p6hgc-meson-0.61.2/lib/python3.10/site-packages/mesonbuild/mtest.py", line 1850, in run_test
    res = await test.run(self)
  File "/nix/store/xn7qzd06y1xmpysvvv31vnynzx7p6hgc-meson-0.61.2/lib/python3.10/site-packages/mesonbuild/mtest.py", line 1394, in run
    await self._run_cmd(harness, cmd)
  File "/nix/store/xn7qzd06y1xmpysvvv31vnynzx7p6hgc-meson-0.61.2/lib/python3.10/site-packages/mesonbuild/mtest.py", line 1448, in _run_cmd
    p = await self._run_subprocess(cmd + extra_cmd,
  File "/nix/store/xn7qzd06y1xmpysvvv31vnynzx7p6hgc-meson-0.61.2/lib/python3.10/site-packages/mesonbuild/mtest.py", line 1422, in _run_subprocess
    p = await asyncio.create_subprocess_exec(*args,
  File "/nix/store/i6svmmq24wl4i10dx0m8blrpl3m3fq4b-python3-3.10.5/lib/python3.10/asyncio/subprocess.py", line 218, in create_subprocess_exec
    transport, protocol = await loop.subprocess_exec(
  File "/nix/store/i6svmmq24wl4i10dx0m8blrpl3m3fq4b-python3-3.10.5/lib/python3.10/asyncio/base_events.py", line 1667, in subprocess_exec
    transport = await self._make_subprocess_transport(
  File "/nix/store/i6svmmq24wl4i10dx0m8blrpl3m3fq4b-python3-3.10.5/lib/python3.10/asyncio/unix_events.py", line 207, in _make_subprocess_transport
    transp = _UnixSubprocessTransport(self, protocol, args, shell,
  File "/nix/store/i6svmmq24wl4i10dx0m8blrpl3m3fq4b-python3-3.10.5/lib/python3.10/asyncio/base_subprocess.py", line 36, in __init__
    self._start(args=args, shell=shell, stdin=stdin, stdout=stdout,
  File "/nix/store/i6svmmq24wl4i10dx0m8blrpl3m3fq4b-python3-3.10.5/lib/python3.10/asyncio/unix_events.py", line 799, in _start
    self._proc = subprocess.Popen(
  File "/nix/store/i6svmmq24wl4i10dx0m8blrpl3m3fq4b-python3-3.10.5/lib/python3.10/subprocess.py", line 969, in __init__
    self._execute_child(args, executable, preexec_fn, close_fds,
  File "/nix/store/i6svmmq24wl4i10dx0m8blrpl3m3fq4b-python3-3.10.5/lib/python3.10/subprocess.py", line 1845, in _execute_child
    raise child_exception_type(errno_num, err_msg, err_filename)
FileNotFoundError: [Errno 2] No such file or directory: '/build/source/po/check-translations.sh'


Ok:                 176 
Expected Fail:      0   
Fail:               0   
Unexpected Pass:    0   
Skipped:            0   
Timeout:            0   

Full log written to /build/source/build/meson-logs/testlog.txt

ERROR: Unhandled python exception

    This is a Meson bug and should be reported!
FAILED: meson-test 
/nix/store/xn7qzd06y1xmpysvvv31vnynzx7p6hgc-meson-0.61.2/bin/meson test --no-rebuild --print-errorlogs
ninja: build stopped: subcommand failed.
```
