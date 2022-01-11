From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: amdvlk: hash mismatch
Date: Tue, 11 Jan 2022 15:55:06 +0000
Message-ID: <154590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154590
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```console
earching for dependencies of /nix/store/hvpqdq0aj2c3m7691dqycskizkjgd727-citrix-workspace-21.12.0.18/opt/citrix-icaclient/util/HdxRtcEngine
The Meson build system
Version: 0.57.1
Source dir: /build/source
Build dir: /build/source/build
Build type: native build
Project name: bottles
Project version: 2021.12.28
Host machine cpu family: x86_64
Host machine cpu: x86_64
  libgtk-3.so.0 -> found: /nix/store/bl0cwvwgch92cfsnli4dsah2gxgdickp-gtk+3-3.24.30/lib/libgtk-3.so.0
Program python3 found: YES (/nix/store/dn4fwp0yx6nsa85cr20cwvdmg64xwmcy-python3-3.9.9/bin/python3)
  libgdk-3.so.0 -> found: /nix/store/bl0cwvwgch92cfsnli4dsah2gxgdickp-gtk+3-3.24.30/lib/libgdk-3.so.0
  libpangocairo-1.0.so.0 -> found: /nix/store/dzsj2n0nmq8nv6w0hvy5vb61kim3rzmd-pango-1.50.0/lib/libpangocairo-1.0.so.0
  libpango-1.0.so.0 -> found: /nix/store/dzsj2n0nmq8nv6w0hvy5vb61kim3rzmd-pango-1.50.0/lib/libpango-1.0.so.0
  libatk-1.0.so.0 -> found: /nix/store/s2jjq7rk5yrzlv9lyralzvpixg4p6jh3-atk-2.36.0/lib/libatk-1.0.so.0
  libcairo-gobject.so.2 -> found: /nix/store/296xl6s9wnv8kzy5xwy9p17aa3nf06fc-cairo-1.16.0/lib/libcairo-gobject.so.2
  libcairo.so.2 -> found: /nix/store/296xl6s9wnv8kzy5xwy9p17aa3nf06fc-cairo-1.16.0/lib/libcairo.so.2
  libgdk_pixbuf-2.0.so.0 -> found: /nix/store/al95l8psvmq5di3vdwa75n8w2m0sj2sy-gdk-pixbuf-2.42.6/lib/libgdk_pixbuf-2.0.so.0
  libgio-2.0.so.0 -> found: /nix/store/lirhad3vmiwbs6jwffdpz2cgyskwgivs-glib-2.70.2/lib/libgio-2.0.so.0
  libgobject-2.0.so.0 -> found: /nix/store/lirhad3vmiwbs6jwffdpz2cgyskwgivs-glib-2.70.2/lib/libgobject-2.0.so.0
Configuring bottles using configuration
  libglib-2.0.so.0 -> found: /nix/store/lirhad3vmiwbs6jwffdpz2cgyskwgivs-glib-2.70.2/lib/libglib-2.0.so.0
  libgthread-2.0.so.0 -> found: /nix/store/lirhad3vmiwbs6jwffdpz2cgyskwgivs-glib-2.70.2/lib/libgthread-2.0.so.0
Found pkg-config: /nix/store/xki218x7y59mhwc1gx8zwjc5235ampnn-pkg-config-wrapper-0.29.2/bin/pkg-config (0.29.2)
  libgstreamer-1.0.so.0 -> found: /nix/store/nvzm9f4vkq3cij8xd5d6z70651wfvk9x-gstreamer-1.18.4/lib/libgstreamer-1.0.so.0
Program glib-compile-resources found: YES (/nix/store/ij5rm5y6lmqzrwqd1zxckhbii3dg2nq5-glib-2.70.2-dev/bin/glib-compile-resources)
  libgstvideo-1.0.so.0 -> found: /nix/store/0611qfg7cd4vqc4pc9yz8q8mvfwxwk1x-gst-plugins-base-1.18.4/lib/libgstvideo-1.0.so.0
Program desktop-file-validate found: YES (/nix/store/b96bdanbnv4q8mnic4ifhzj2qbmq3hwr-desktop-file-utils-0.26/bin/desktop-file-validate)
Program appstream-util found: YES (/nix/store/nqdvgsxb5mgsk3z1n8c7p1q0is6dffrs-appstream-glib-0.7.18-dev/bin/appstream-util)
Program glib-compile-schemas found: YES (/nix/store/ij5rm5y6lmqzrwqd1zxckhbii3dg2nq5-glib-2.70.2-dev/bin/glib-compile-schemas)
Program build-aux/meson/postinstall.py found: YES (/build/source/build-aux/meson/postinstall.py)
Build targets in project: 6

warning: dumping very large path (> 256 MiB); this may run out of memory
error: hash mismatch in fixed-output derivation '/nix/store/b253vhdbfr7qd1khdiw63j66108485gm-amdvlk-src.drv':
         specified: sha256-9HKkpWbDiSqMI1KraIXnFioEnTYFh6Sddtm72vZMsK4=
            got:    sha256-M+58gJjP33yOuq6RYN73HG7wACPaYRz7WFC/AFFGMzw=
error: 1 dependencies of derivation '/nix/store/48lcffg5pxlv95l9blxdd7lz9cnbi98r-amdvlk-2021.Q4.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6xwsndlagzrkk91zszvzc3v591w5xcfc-opengl-drivers.drv' failed to build
error: 1 dependencies of derivation '/nix/store/nk2spmg97n5aiw9hbdbi3z8gas3cb3kv-steam-run-usr-target.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rcmq2im7mcwhmnbwxmlynkzfik19iqbb-steam-usr-target.drv' failed to build
error: 1 dependencies of derivation '/nix/store/22xvd4a87w36rgscsq82x2d2baswxlzk-nixos-tmpfiles.d.drv' failed to build
error: 1 dependencies of derivation '/nix/store/sdvym3dmr3fb2c472x12naqdzi777v7p-steam-fhs.drv' failed to build
error: 1 dependencies of derivation '/nix/store/n6cakxgp6w8djqnp2sq9hnp921gsdlp8-steam-run-fhs.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vpq30k9hfx4jwidcwzqfws1iy02jjqvf-steam-run.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8wcdpwdf9fkl8fc6d7gq80rmiinq5629-steam.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mbpz0vzv4svi6qqxk4iy0kplpi4dg37b-tmpfiles.d.drv' failed to build
error: 1 dependencies of derivation '/nix/store/97c0cxiw6p7bg9bwx74qfpbc1z3a2hh4-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ml4mn06xb92bh38wq74gdk9s1226gvg0-steam-run.drv' failed to build
error: 1 dependencies of derivation '/nix/store/72l2sxkwb9g7sv1wp9m8dca5wvrzr83j-steam.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2j1ccrymp3d5gpi93nsf8fa888bp5n9k-nixos-system-nixos-t14s-22.05pre344851.0ecf7d41481.drv' failed to build
```

### Notify maintainers
@Flakebi 

### Metadata
```console
✘ asbachb@nixos-t14s  ~  nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.06 MiB download, 0.30 MiB unpacked):
  /nix/store/jaa5l5g36aj1wwlmk9lqhslclmdqms3x-bash-interactive-5.1-p12-dev
copying path '/nix/store/jaa5l5g36aj1wwlmk9lqhslclmdqms3x-bash-interactive-5.1-p12-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.12, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.1`
 - channels(asbachb): `""`
 - channels(root): `"nixos-22.05pre344851.0ecf7d41481, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/154590
