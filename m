From: "dainslef" <dainslef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: error: builder for '/nix/store/pbwah23n5vhb64bpdb39hb3hpv6v325f-fprintd-tod-1.90.9.drv' failed with exit code 1
Date: Sat, 28 May 2022 23:57:55 +0000
Message-ID: <175212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175212
X-GitHub-Login: dainslef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. The fprint reader in my device is supported by `libfprint-2-tod1-goodix`.
2. I use these config:
```nix
services = {
    fprintd = {
      enable = true;
      tod = {
        enable = true;
        driver = pkgs.libfprint-2-tod1-goodix;
      };
    };
}
```

### Build log
```
exporting https://git.launchpad.net/~oem-solutions-engineers/libfprint-2-tod1-goodix/+git/libfprint-2-tod1-goodix (rev 882735c6366fbe30149eea5cfd6d0ddff880f0e4) into /nix/store/l6hcp764qg5yaqxinbrjdbw5cwzjv1ad-libfprint-2-tod1-goodix-882735c
Initialized empty Git repository in /nix/store/l6hcp764qg5yaqxinbrjdbw5cwzjv1ad-libfprint-2-tod1-goodix-882735c/.git/
unpacking sources
unpacking source archive /nix/store/5dhsyf1wir30cc0a0cki2g14l2vlizv0-source
source root is source
patching sources
patching script interpreter paths in po/check-translations.sh tests/unittest_inspector.py
po/check-translations.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/0d3wgx8x6dxdb2cpnq105z23hah07z7l-bash-5.1-p16/bin/bash"
tests/unittest_inspector.py: interpreter directive changed from "#! /usr/bin/env python3" to "/nix/store/vzqny68wq33dcg4hkdala51n5vqhpnwc-python3-3.9.12/bin/python3"
configuring
meson flags: --buildtype=plain         --libdir=/nix/store/kr9j3wn25n2gdmld91451zd2fnfsn8xq-fprintd-tod-1.90.9/lib --libexecdir=/nix/store/kr9j3wn25n2gdmld91451zd2fnfsn8xq-fprintd-tod-1.90.9/libexec         --bindir=/nix/store/kr9j3wn25n2gdmld91451zd2fnfsn8xq-fprintd-tod-1.90.9/bin --sbindir=/nix/store/kr9j3wn25n2gdmld91451zd2fnfsn8xq-fprintd-tod-1.90.9/sbin         --includedir=/nix/store/kr9j3wn25n2gdmld91451zd2fnfsn8xq-fprintd-tod-1.90.9/include         --mandir=/nix/store/kr9j3wn25n2gdmld91451zd2fnfsn8xq-fprintd-tod-1.90.9/share/man --infodir=/nix/store/kr9j3wn25n2gdmld91451zd2fnfsn8xq-fprintd-tod-1.90.9/share/info         --localedir=/nix/store/kr9j3wn25n2gdmld91451zd2fnfsn8xq-fprintd-tod-1.90.9/share/locale         -Dauto_features=enabled         -Dwrap_mode=nodownload         --prefix=/nix/store/kr9j3wn25n2gdmld91451zd2fnfsn8xq-fprintd-tod-1.90.9 -Dgtk_doc=true -Dpam_modules_dir=/nix/store/kr9j3wn25n2gdmld91451zd2fnfsn8xq-fprintd-tod-1.90.9/lib/security -Dsysconfdir=/nix/store/kr9j3wn25n2gdmld91451zd2fnfsn8xq-fprintd-tod-1.90.9/etc -Ddbus_service_dir=/nix/store/kr9j3wn25n2gdmld91451zd2fnfsn8xq-fprintd-tod-1.90.9/share/dbus-1/system-services -Dsystemd_system_unit_dir=/nix/store/kr9j3wn25n2gdmld91451zd2fnfsn8xq-fprintd-tod-1.90.9/lib/systemd/system 
The Meson build system
Version: 0.61.2
Source dir: /build/source
Build dir: /build/source/build
Build type: native build
Project name: fprintd
Project version: 1.90.9
C compiler for the host machine: gcc (gcc 11.3.0 "gcc (GCC) 11.3.0")
C linker for the host machine: gcc ld.bfd 2.38
Host machine cpu family: x86_64
Host machine cpu: x86_64
Compiler for C supports arguments -fno-strict-aliasing: YES 
Compiler for C supports arguments -Wcast-align: YES 
Compiler for C supports arguments -Werror=address: YES 
Compiler for C supports arguments -Werror=array-bounds: YES 
Compiler for C supports arguments -Werror=empty-body: YES 
Compiler for C supports arguments -Werror=implicit: YES 
Compiler for C supports arguments -Werror=init-self: YES 
Compiler for C supports arguments -Werror=int-to-pointer-cast: YES 
Compiler for C supports arguments -Werror=main: YES 
Compiler for C supports arguments -Werror=missing-braces: YES 
Compiler for C supports arguments -Werror=nonnull: YES 
Compiler for C supports arguments -Werror=pointer-to-int-cast: YES 
Compiler for C supports arguments -Werror=redundant-decls: YES 
Compiler for C supports arguments -Werror=return-type: YES 
Compiler for C supports arguments -Werror=sequence-point: YES 
Compiler for C supports arguments -Werror=trigraphs: YES 
Compiler for C supports arguments -Werror=write-strings: YES 
Compiler for C supports arguments -Wformat-nonliteral: YES 
Compiler for C supports arguments -Wformat-security: YES 
Compiler for C supports arguments -Wformat=2: YES 
Compiler for C supports arguments -Wignored-qualifiers: YES 
Compiler for C supports arguments -Wimplicit-function-declaration: YES 
Compiler for C supports arguments -Wlogical-op: YES 
Compiler for C supports arguments -Wmissing-declarations: YES 
Compiler for C supports arguments -Wmissing-format-attribute: YES 
Compiler for C supports arguments -Wmissing-include-dirs: YES 
Compiler for C supports arguments -Wmissing-noreturn: YES 
Compiler for C supports arguments -Wmissing-prototypes: YES 
Compiler for C supports arguments -Wnested-externs: YES 
Compiler for C supports arguments -Wold-style-definition: YES 
Compiler for C supports arguments -Wpointer-arith: YES 
Compiler for C supports arguments -Wshadow: YES 
Compiler for C supports arguments -Wstrict-prototypes: YES 
Compiler for C supports arguments -Wtype-limits: YES 
Compiler for C supports arguments -Wundef: YES 
Compiler for C supports arguments -Wunused: YES 
Compiler for C supports arguments -Wno-unused-parameter: YES 
Compiler for C supports arguments -Wno-pedantic: YES 
Found pkg-config: /nix/store/pgzxjz68spd4vr2xw5ba3vvgnj1bh62p-pkg-config-wrapper-0.29.2/bin/pkg-config (0.29.2)
Run-time dependency glib-2.0 found: YES 2.72.1
Run-time dependency gio-2.0 found: YES 2.72.1
Run-time dependency gio-unix-2.0 found: YES 2.72.1
Run-time dependency gmodule-2.0 found: YES 2.72.1
Run-time dependency libfprint-2 found: YES 1.90.7+git20210222+tod1
Run-time dependency polkit-gobject-1 found: YES 0.120
Run-time dependency dbus-1 found: YES 1.14.0
Run-time dependency libsystemd found: YES 250
Has header "security/pam_modules.h" : YES 
Library pam found: YES
Program pod2man found: YES (/nix/store/hpppiam2slc5x9jbf7g67051bygf0bzi-perl-5.34.1/bin/pod2man)
Program xsltproc found: YES (/nix/store/kif912apa7hcbb3gr3rk2725s17wnzaa-libxslt-1.1.35-bin/bin/xsltproc)
Run-time dependency systemd found: YES 250
Run-time dependency pam_wrapper found: YES 1.1.3
Program xmllint found: NO
Program python3 found: YES (/nix/store/vzqny68wq33dcg4hkdala51n5vqhpnwc-python3-3.9.12/bin/python3)
building '/nix/store/jykyfkbfkbbcbbcpr2nya5mzgp2jjvfl-libfprint-2-tod1-goodix-882735c.drv'...
WARNING: You should add the boolean check kwarg to the run_command call.
         It currently defaults to false,
         but it will default to true in future releases of meson.
         See also: https://github.com/mesonbuild/meson/issues/9300
Configuring config.h using configuration
Program bash found: YES (/nix/store/0d3wgx8x6dxdb2cpnq105z23hah07z7l-bash-5.1-p16/bin/bash)

src/meson.build:18:0: ERROR: gnome.gdbus_codegen keyword argument 'sources' was of type array[CustomTarget] but should have been array[str | File]

A full log can be found at /build/source/build/meson-logs/meson-log.txt
exporting https://git.launchpad.net/~oem-solutions-engineers/libfprint-2-tod1-goodix/+git/libfprint-2-tod1-goodix (rev 882735c6366fbe30149eea5cfd6d0ddff880f0e4) into /nix/store/l6hcp764qg5yaqxinbrjdbw5cwzjv1ad-libfprint-2-tod1-goodix-882735c
Initialized empty Git repository in /nix/store/l6hcp764qg5yaqxinbrjdbw5cwzjv1ad-libfprint-2-tod1-goodix-882735c/.git/
error: builder for '/nix/store/pbwah23n5vhb64bpdb39hb3hpv6v325f-fprintd-tod-1.90.9.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/11cjs1jwiixa6i85m8v6h20n508qai57-dbus-1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3ivdh5cj71qm5akc6ni91aqn8kjpzfmh-fprintd-tod-1.90.9_fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rm6i4k96ih88x7v4rmfpdrs1mdc9ar1x-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/iwdagafhzgnz0vdi6bprhsjij1mx1gr1-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/h5caw68zv5fh40bf2gy275ghgi033k67-nixos-system-MATEBOOK-X-2021-22.11pre380684.83658b28fe6.drv' failed to build

```

### Additional context
Nothing.

### Notify maintainers
@abbradar 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.7-zen1, NixOS, 22.11 (Raccoon), 22.11pre380684.83658b28fe6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/175212
