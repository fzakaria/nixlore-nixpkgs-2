From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gst_all_1.gst-plugins-bad: adds voaacenc support
Date: Mon, 22 Feb 2021 03:40:39 +0000
Message-ID: <113822.c783054726@nixpkgs.nixlore.dev>
In-Reply-To: <113822@nixpkgs.nixlore.dev>
References: <113822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113822#issuecomment-783054726
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fractal builds fine here:
```
building
build flags: -j16 -l16
[1/4] Generating resources_gresource with a custom commandes_merge with a custom command
xml-stripblanks preprocessing requested, but XMLLINT is not set, and xmllint is not in PATH
[1/4] Generating cargo-build with a custom command
RELEASE MODE
   Compiling pkg-config v0.3.18
   Compiling libc v0.2.74
   Compiling proc-macro2 v1.0.19
   Compiling unicode-xid v0.2.1
   Compiling syn v1.0.38
   Compiling autocfg v1.0.0
   Compiling lazy_static v1.4.0
   Compiling memchr v2.3.3
   Compiling cfg-if v0.1.10
   Compiling futures-core v0.3.5
   Compiling slab v0.4.2
   Compiling proc-macro-hack v0.5.18
   Compiling bitflags v1.2.1
   Compiling pin-project-internal v0.4.23
   Compiling futures-sink v0.3.5
   Compiling proc-macro-nested v0.1.6
   Compiling once_cell v1.4.0
   Compiling pin-utils v0.1.0
   Compiling futures-io v0.3.5
   Compiling autocfg v0.1.7
   Compiling serde_derive v1.0.114
   Compiling serde v1.0.114
   Compiling rand_core v0.4.2
   Compiling log v0.4.11
   Compiling cc v1.0.58
   Compiling typenum v1.12.0
   Compiling ryu v1.0.5
   Compiling siphasher v0.2.3
   Compiling byteorder v1.3.4
   Compiling bytes v0.5.6
   Compiling serde_json v1.0.57
   Compiling fnv v1.0.7
   Compiling gio v0.8.1
   Compiling version_check v0.9.2
   Compiling tinyvec v0.3.3
   Compiling pango v0.8.0
   Compiling pin-project-lite v0.1.7
   Compiling string_cache_shared v0.3.0
   Compiling matches v0.1.8
   Compiling cairo-rs v0.8.1
   Compiling itoa v0.4.6
   Compiling adler v0.2.3
   Compiling proc-macro2 v0.4.30
   Compiling unicode-xid v0.1.0
   Compiling gdk-pixbuf v0.8.0
   Compiling getrandom v0.1.14
   Compiling openssl v0.10.30
   Compiling foreign-types-shared v0.1.1
   Compiling new_debug_unreachable v1.0.4
   Compiling syn v0.15.44
   Compiling gdk v0.12.1
   Compiling atk v0.8.0
   Compiling mac v0.1.1
   Compiling gstreamer v0.15.7
   Compiling httparse v1.3.4
   Compiling native-tls v0.2.4
   Compiling crc32fast v1.2.0
   Compiling ucd-trie v0.1.3
   Compiling gtk v0.8.1
   Compiling precomputed-hash v0.1.1
   Compiling openssl-probe v0.1.2
   Compiling try-lock v0.2.3
   Compiling failure_derive v0.1.8
   Compiling gimli v0.22.0
   Compiling muldiv v0.2.1
   Compiling unicode-segmentation v1.6.0
   Compiling regex-syntax v0.6.18
   Compiling utf-8 v0.7.5
   Compiling byte-tools v0.3.1
   Compiling either v1.5.3
   Compiling subtle v1.0.0
   Compiling ppv-lite86 v0.2.8
   Compiling object v0.20.0
   Compiling tower-service v0.3.0
   Compiling opaque-debug v0.2.3
   Compiling gstreamer-base v0.15.4
   Compiling percent-encoding v2.1.0
   Compiling maplit v1.0.2
   Compiling rustc-demangle v0.1.16
   Compiling encoding_rs v0.8.23
   Compiling percent-encoding v1.0.1
   Compiling unicode-width v0.1.8
   Compiling pangocairo v0.9.0
   Compiling gstreamer-video v0.15.7
   Compiling mime v0.3.16
   Compiling dtoa v0.4.6
   Compiling gstreamer-player v0.15.5
   Compiling gstreamer-pbutils v0.15.1
   Compiling ansi_term v0.11.0
   Compiling fake-simd v0.1.2
   Compiling base64 v0.12.3
   Compiling unchecked-index v0.2.2
   Compiling vec_map v0.8.2
   Compiling strsim v0.8.0
   Compiling ipnet v2.3.0
   Compiling ansi_term v0.12.1
   Compiling entities v1.0.1
   Compiling unicode_categories v0.1.1
   Compiling typed-arena v1.7.0
   Compiling md5 v0.7.0
   Compiling fragile v1.0.0
   Compiling tracing-core v0.1.13
   Compiling thread_local v1.0.1
   Compiling futures-channel v0.3.5
   Compiling futures-task v0.3.5
   Compiling rand_core v0.3.1
   Compiling rand_jitter v0.1.4
   Compiling phf_shared v0.7.24
   Compiling unicode-bidi v0.3.4
   Compiling num-traits v0.2.12
   Compiling num-integer v0.1.43
   Compiling num-bigint v0.2.6
   Compiling num-rational v0.2.4
   Compiling hashbrown v0.8.1
   Compiling indexmap v1.5.0
   Compiling num-complex v0.2.4
   Compiling num-iter v0.1.41
   Compiling rand_chacha v0.1.1
   Compiling rand_pcg v0.1.2
   Compiling rand v0.6.5
   Compiling miniz_oxide v0.4.0
   Compiling unicode-normalization v0.1.13
   Compiling http v0.2.1
   Compiling foreign-types v0.3.2
   Compiling glib-sys v0.9.1
   Compiling gobject-sys v0.9.1
   Compiling gio-sys v0.9.1
   Compiling pango-sys v0.9.1
   Compiling cairo-sys-rs v0.9.2
   Compiling gstreamer-sys v0.8.1
   Compiling gdk-pixbuf-sys v0.9.1
   Compiling gstreamer-base-sys v0.8.1
   Compiling atk-sys v0.9.1
   Compiling gdk-sys v0.9.1
   Compiling gtk-sys v0.9.2
   Compiling gstreamer-video-sys v0.8.1
   Compiling gstreamer-audio-sys v0.8.1
   Compiling pangocairo-sys v0.10.1
   Compiling gstreamer-pbutils-sys v0.8.1
   Compiling gstreamer-player-sys v0.8.1
   Compiling gspell-sys v0.4.0
   Compiling sourceview4-sys v0.2.0 (https://gitlab.gnome.org/World/Rust/sourceview4-rs.git?rev=fa8819fa7ecbe56f44d951656d3825f468915754#fa8)
   Compiling libhandy-sys v0.5.0
   Compiling futf v0.1.4
   Compiling unicase v2.6.0
   Compiling pest v2.1.3
   Compiling block-padding v0.1.5
   Compiling itertools v0.8.2
   Compiling paste-impl v0.1.18
   Compiling heck v0.3.1
   Compiling textwrap v0.11.0
   Compiling openssl-sys v0.9.58
   Compiling lmdb-sys v0.8.0
   Compiling gettext-sys v0.19.9 (https://github.com/danigm/gettext-rs?branch=no-gettext#61938b9f)
   Compiling rand_xorshift v0.1.1
   Compiling rand_isaac v0.1.1
   Compiling rand_hc v0.1.0
   Compiling phf v0.7.24
   Compiling addr2line v0.13.0
   Compiling idna v0.2.0
   Compiling idna v0.1.5
   Compiling tendril v0.4.1
   Compiling http-body v0.3.1
   Compiling aho-corasick v0.7.13
   Compiling linkify v0.3.1
   Compiling twoway v0.2.1
   Compiling pest_meta v2.1.3
   Compiling tracing v0.1.18
   Compiling want v0.3.0
   Compiling paste v0.1.18
   Compiling quote v1.0.7
   Compiling iovec v0.1.4
   Compiling net2 v0.2.34
   Compiling num_cpus v1.13.0
   Compiling time v0.1.43
   Compiling socket2 v0.3.12
   Compiling atty v0.2.14
   Compiling rand_os v0.1.3
   Compiling dirs-sys v0.3.5
   Compiling dbus v0.2.3
   Compiling backtrace v0.3.50
   Compiling url v1.7.2
   Compiling flate2 v1.0.16
   Compiling quote v0.6.13
   Compiling generic-array v0.12.3
   Compiling bytes v0.4.12
   Compiling regex v1.3.9
   Compiling mio v0.6.22
   Compiling rand_core v0.5.1
   Compiling clap v2.33.2
   Compiling loggerv v0.7.2
   Compiling dirs v2.0.2
   Compiling directories v2.0.2
   Compiling mime_guess v2.0.3
   Compiling async-compression v0.3.5
   Compiling digest v0.8.1
   Compiling block-cipher-trait v0.6.2
   Compiling crypto-mac v0.7.0
   Compiling block-buffer v0.7.3
   Compiling rand_chacha v0.2.2
   Compiling tokio v0.2.22
   Compiling locale_config v0.2.3
   Compiling lmdb v0.8.0

   Compiling phf_generator v0.7.24
   Compiling aes-soft v0.3.3
   Compiling block-modes v0.3.3
   Compiling hmac v0.7.1
   Compiling sha2 v0.8.2
   Compiling rand v0.7.3
   Compiling gettext-rs v0.4.2 (https://github.com/danigm/gettext-rs?branch=no-gettext#61938b9f)
   Compiling synstructure v0.12.4
   Compiling pest_generator v2.1.3
   Compiling tokio-util v0.3.1
   Compiling string_cache_codegen v0.4.4
   Compiling phf_codegen v0.7.24
   Compiling aes v0.3.2
   Compiling hkdf v0.8.0
   Compiling num v0.2.1
   Compiling tokio-tls v0.3.1
   Compiling secret-service v1.1.0
   Compiling string_cache v0.7.5
   Compiling html5ever v0.23.0
   Compiling futures-macro v0.3.5
   Compiling thiserror-impl v1.0.20
   Compiling strum_macros v0.18.0
   Compiling pest_derive v2.1.0
   Compiling failure v0.1.8
   Compiling thiserror v1.0.20
   Compiling comrak v0.7.0
   Compiling pin-project v0.4.23
   Compiling futures-util v0.3.5
   Compiling strum v0.18.0
   Compiling futures-executor v0.3.5
   Compiling h2 v0.2.6
   Compiling glib v0.9.3
   Compiling futures v0.3.5
   Compiling tokio-socks v0.2.2
   Compiling url v2.1.1
   Compiling bincode v1.3.1
   Compiling ruma-identifiers v0.17.1
   Compiling either v1.5.99 (https://github.com/danigm/either.git?rev=60c99bc0723491e2dfd42bbe9b485c5f9323e96b#60c99bc0)
   Compiling chrono v0.4.13
   Compiling mdl v1.0.4
   Compiling serde_urlencoded v0.6.1
   Compiling hyper v0.13.7
   Compiling markup5ever v0.8.1
   Compiling letter-avatar v1.2.1
   Compiling hyper-tls v0.4.3
   Compiling reqwest v0.10.7
   Compiling ammonia v2.1.2
   Compiling html2pango v0.3.2
   Compiling fractal-matrix-api v4.4.0 (/build/source/fractal-matrix-api)
   Compiling gspell v0.4.0
   Compiling libhandy v0.5.0
   Compiling sourceview4 v0.2.0 (https://gitlab.gnome.org/World/Rust/sourceview4-rs.git?rev=fa8819fa7ecbe56f44d951656d3825f468915754#fa8819f)
   Compiling fractal-gtk v4.4.0 (/build/source/fractal-gtk)
    Finished release [optimized + debuginfo] target(s) in 4m 11s
[3/4] Generating org.gnome.Fractal.metainfo.xml_fractal-gtk@res_merge with a custom command
running tests
check flags: -j16 -l16 test
[0/1] Running all tests.

1/1 cargo-test OK             637.14s


Ok:                 1
Expected Fail:      0
Fail:               0
Unexpected Pass:    0
Skipped:            0
Timeout:            0

Full log written to /build/source/build/meson-logs/testlog.txt
glibPreInstallPhase
glibPreInstallPhase
installing
install flags: install
[0/1] Installing files.
Installing fractal-gtk/res/org.gnome.Fractal.desktop to /nix/store/nycs8azfyr1389faagscm16wm0mlf133-fractal-4.4.0/share/applications
Installing fractal-gtk/res/org.gnome.Fractal.metainfo.xml to /nix/store/nycs8azfyr1389faagscm16wm0mlf133-fractal-4.4.0/share/metainfo
Installing fractal-gtk/src/fractal to /nix/store/nycs8azfyr1389faagscm16wm0mlf133-fractal-4.4.0/bin
This file does not have an rpath.
b'/nix/store/nycs8azfyr1389faagscm16wm0mlf133-fractal-4.4.0/lib64:/nix/store/nycs8azfyr1389faagscm16wm0mlf133-fractal-4.4.0/lib:/nix/store/a'
Installing /build/source/fractal-gtk/res/icons/hicolor/scalable/apps/org.gnome.Fractal.svg to /nix/store/nycs8azfyr1389faagscm16wm0mlf133-frs
Installing /build/source/fractal-gtk/res/icons/hicolor/symbolic/apps/org.gnome.Fractal-symbolic.svg to /nix/store/nycs8azfyr1389faagscm16wm0s
Installing /build/source/fractal-gtk/res/org.gnome.Fractal.gschema.xml to /nix/store/nycs8azfyr1389faagscm16wm0mlf133-fractal-4.4.0/share/gls
Running custom install script '/nix/store/i33nc1kgmlsqyrgnxr5jld39w6l2f70b-meson-0.56.0/bin/meson --internal gettext install --subdir=fracta'
Installing /build/source/build/fractal-gtk/po/ca.gmo to /nix/store/nycs8azfyr1389faagscm16wm0mlf133-fractal-4.4.0/share/locale/ca/LC_MESSAGEo
Installing /build/source/build/fractal-gtk/po/cs.gmo to /nix/store/nycs8azfyr1389faagscm16wm0mlf133-fractal-4.4.0/share/locale/cs/LC_MESSAGEo
Installing /build/source/build/fractal-gtk/po/de.gmo to /nix/store/nycs8azfyr1389faagscm16wm0mlf133-fractal-4.4.0/share/locale/de/LC_MESSAGEo
Installing /build/source/build/fractal-gtk/po/el.gmo to /nix/store/nycs8azfyr1389faagscm16wm0mlf133-fractal-4.4.0/share/locale/el/LC_MESSAGEo
Installing /build/source/build/fractal-gtk/po/en_GB.gmo to /nix/store/nycs8azfyr1389faagscm16wm0mlf133-fractal-4.4.0/share/locale/en_GB/LC_Mo
Installing /build/source/build/fractal-gtk/po/eo.gmo to /nix/store/nycs8azfyr1389faagscm16wm0mlf133-fractal-4.4.0/share/locale/eo/LC_MESSAGEo
Installing /build/source/build/fractal-gtk/po/es.gmo to /nix/store/nycs8azfyr1389faagscm16wm0mlf133-fractal-4.4.0/share/locale/es/LC_MESSAGEo
Installing /build/source/build/fractal-gtk/po/eu.gmo to /nix/store/nycs8azfyr1389faagscm16wm0mlf133-fractal-4.4.0/share/locale/eu/LC_MESSAGEo
Installing /build/source/build/fractal-gtk/po/fi.gmo to /nix/store/nycs8azfyr1389faagscm16wm0mlf133-fractal-4.4.0/share/locale/fi/LC_MESSAGEo
Installing /build/source/build/fractal-gtk/po/fr.gmo to /nix/store/nycs8azfyr1389faagscm16wm0mlf133-fractal-4.4.0/share/locale/fr/LC_MESSAGEo
Installing /build/source/build/fractal-gtk/po/fur.gmo to /nix/store/nycs8azfyr1389faagscm16wm0mlf133-fractal-4.4.0/share/locale/fur/LC_MESSAo
Installing /build/source/build/fractal-gtk/po/hu.gmo to /nix/store/nycs8azfyr1389faagscm16wm0mlf133-fractal-4.4.0/share/locale/hu/LC_MESSAGEo
Installing /build/source/build/fractal-gtk/po/id.gmo to /nix/store/nycs8azfyr1389faagscm16wm0mlf133-fractal-4.4.0/share/locale/id/LC_MESSAGEo
Installing /build/source/build/fractal-gtk/po/it.gmo to /nix/store/nycs8azfyr1389faagscm16wm0mlf133-fractal-4.4.0/share/locale/it/LC_MESSAGEo
Installing /build/source/build/fractal-gtk/po/kk.gmo to /nix/store/nycs8azfyr1389faagscm16wm0mlf133-fractal-4.4.0/share/locale/kk/LC_MESSAGEo
Installing /build/source/build/fractal-gtk/po/nl.gmo to /nix/store/nycs8azfyr1389faagscm16wm0mlf133-fractal-4.4.0/share/locale/nl/LC_MESSAGEo
Installing /build/source/build/fractal-gtk/po/pl.gmo to /nix/store/nycs8azfyr1389faagscm16wm0mlf133-fractal-4.4.0/share/locale/pl/LC_MESSAGEo
Installing /build/source/build/fractal-gtk/po/pt_BR.gmo to /nix/store/nycs8azfyr1389faagscm16wm0mlf133-fractal-4.4.0/share/locale/pt_BR/LC_Mo
Installing /build/source/build/fractal-gtk/po/ro.gmo to /nix/store/nycs8azfyr1389faagscm16wm0mlf133-fractal-4.4.0/share/locale/ro/LC_MESSAGEo
Installing /build/source/build/fractal-gtk/po/ru.gmo to /nix/store/nycs8azfyr1389faagscm16wm0mlf133-fractal-4.4.0/share/locale/ru/LC_MESSAGEo
Installing /build/source/build/fractal-gtk/po/sk.gmo to /nix/store/nycs8azfyr1389faagscm16wm0mlf133-fractal-4.4.0/share/locale/sk/LC_MESSAGEo
Installing /build/source/build/fractal-gtk/po/sv.gmo to /nix/store/nycs8azfyr1389faagscm16wm0mlf133-fractal-4.4.0/share/locale/sv/LC_MESSAGEo
Installing /build/source/build/fractal-gtk/po/tr.gmo to /nix/store/nycs8azfyr1389faagscm16wm0mlf133-fractal-4.4.0/share/locale/tr/LC_MESSAGEo
Installing /build/source/build/fractal-gtk/po/uk.gmo to /nix/store/nycs8azfyr1389faagscm16wm0mlf133-fractal-4.4.0/share/locale/uk/LC_MESSAGEo
Installing /build/source/build/fractal-gtk/po/zh_CN.gmo to /nix/store/nycs8azfyr1389faagscm16wm0mlf133-fractal-4.4.0/share/locale/zh_CN/LC_Mo
Running custom install script '/build/source/scripts/meson_post_install.py'
Update icon cache...
gtk-update-icon-cache: Cache file created successfully.
Compiling gsettings schemas...
glibPreFixupPhase
glibPreFixupPhase
gappsWrapperArgsHook
dropIconThemeCache
Removing /nix/store/nycs8azfyr1389faagscm16wm0mlf133-fractal-4.4.0/share/icons/hicolor/icon-theme.cache
post-installation fixup
Wrapping program '/nix/store/nycs8azfyr1389faagscm16wm0mlf133-fractal-4.4.0/bin/fractal'
shrinking RPATHs of ELF executables and libraries in /nix/store/nycs8azfyr1389faagscm16wm0mlf133-fractal-4.4.0
shrinking /nix/store/nycs8azfyr1389faagscm16wm0mlf133-fractal-4.4.0/bin/.fractal-wrapped
strip is /nix/store/9f8y44vmjnwdjvzlff0gm3f3g6ycyyqy-binutils-2.35.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/nycs8azfyr1389faagscm16wm0mlf133-fractal-4.4.0/bin
patching script interpreter paths in /nix/store/nycs8azfyr1389faagscm16wm0mlf133-fractal-4.4.0
checking for references to /build/ in /nix/store/nycs8azfyr1389faagscm16wm0mlf133-fractal-4.4.0...
/nix/store/nycs8azfyr1389faagscm16wm0mlf133-fractal-4.4.0
```
My guess is that it got killed, running tests needs to recompile pretty much everything (slow!), but does not emit any output.

I included a patch for the various small fixes on `gst_all_1.gst-plugins-bad`
