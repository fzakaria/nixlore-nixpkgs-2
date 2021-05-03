From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: citrix_workspace: could not satisfy dependency
Date: Mon, 03 May 2021 02:51:28 +0000
Message-ID: <121552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121552
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
It seems that `citrix_workspace` is unable to build in current master (d0dc38c19ff3e23c9fbad48939dbd1ba18267924).

**To Reproduce**
Steps to reproduce the behavior:
1. git checkout d0dc38c19ff3e23c9fbad48939dbd1ba18267924
2. nix-build . -A citrix_workspace
```
setting RPATH to: /nix/store/b2rb9zf2qmwkzb29dyjg0qan421hnpnl-glib-2.66.8/lib:/nix/store/z1cgaslpbaljrqiyawzzf6pzx1ks0nj2-gtk+-2.24.32/lib:/nix/store/z1cgaslpbaljrqiyawzzf6pzx1ks0nj2-gtk+-2.24.32/lib:/nix/store/giz68wxfkxg21rq38cbwhjrs8nyh4ih1-pango-1.48.3/lib:/nix/store/3i52y1ky0rf8m7bd5727jy9d5rj9klzx-atk-2.36.0/lib:/nix/store/gnqpb9my6070234qqkr2yyf2d2m4884b-cairo-1.16.0/lib:/nix/store/70rjmwippnbf69mdy6scx5qxcd22p3dw-gdk-pixbuf-2.42.2/lib:/nix/store/b2rb9zf2qmwkzb29dyjg0qan421hnpnl-glib-2.66.8/lib:/nix/store/giz68wxfkxg21rq38cbwhjrs8nyh4ih1-pango-1.48.3/lib:/nix/store/giz68wxfkxg21rq38cbwhjrs8nyh4ih1-pango-1.48.3/lib:/nix/store/b2rb9zf2qmwkzb29dyjg0qan421hnpnl-glib-2.66.8/lib:/nix/store/b2rb9zf2qmwkzb29dyjg0qan421hnpnl-glib-2.66.8/lib:/nix/store/h3grgay6ljn07jn1ks6jya6dranvzwly-fontconfig-2.13.92-lib/lib:/nix/store/szvsmgabwajpdpdlp3snzrfil85pv0q3-freetype-2.10.4/lib:/nix/store/9ilyrqidrjbqvmnn8ykjc7lygdd86g7q-gcc-10.2.0-lib/lib
searching for dependencies of /nix/store/k8hnx882z0js5rknj7sbax3q28w0p4mw-citrix-workspace-21.3.0.38/opt/citrix-icaclient/PDCRYPT1.DLL
searching for dependencies of /nix/store/k8hnx882z0js5rknj7sbax3q28w0p4mw-citrix-workspace-21.3.0.38/opt/citrix-icaclient/VORBIS.DLL
  libvorbis.so.0 -> found: /nix/store/ajk38hvidd0qrnf9wgjkfpmf1lav1www-libvorbis-1.3.7/lib/libvorbis.so.0
  libvorbisenc.so.2 -> found: /nix/store/ajk38hvidd0qrnf9wgjkfpmf1lav1www-libvorbis-1.3.7/lib/libvorbisenc.so.2
  libogg.so.0 -> found: /nix/store/j3xzsykg2jx4cdf368kmvlfcdfngr9l0-libogg-1.3.4/lib/libogg.so.0
  libstdc++.so.6 -> found: /nix/store/9ilyrqidrjbqvmnn8ykjc7lygdd86g7q-gcc-10.2.0-lib/lib/libstdc++.so.6
setting RPATH to: /nix/store/ajk38hvidd0qrnf9wgjkfpmf1lav1www-libvorbis-1.3.7/lib:/nix/store/ajk38hvidd0qrnf9wgjkfpmf1lav1www-libvorbis-1.3.7/lib:/nix/store/j3xzsykg2jx4cdf368kmvlfcdfngr9l0-libogg-1.3.4/lib:/nix/store/9ilyrqidrjbqvmnn8ykjc7lygdd86g7q-gcc-10.2.0-lib/lib
searching for dependencies of /nix/store/k8hnx882z0js5rknj7sbax3q28w0p4mw-citrix-workspace-21.3.0.38/opt/citrix-icaclient/VDSCARD.DLL
autoPatchelfHook could not satisfy dependency libdrm.so.2 wanted by /nix/store/k8hnx882z0js5rknj7sbax3q28w0p4mw-citrix-workspace-21.3.0.38/opt/citrix-icaclient/cef/libcef.so
autoPatchelfHook could not satisfy dependency libgbm.so.1 wanted by /nix/store/k8hnx882z0js5rknj7sbax3q28w0p4mw-citrix-workspace-21.3.0.38/opt/citrix-icaclient/cef/libcef.so
Add the missing dependencies to the build inputs or set autoPatchelfIgnoreMissingDeps=true
builder for '/nix/store/mn0cb4qvxkg74nzda3k1awwyfxil29yx-citrix-workspace-21.3.0.38.drv' failed with exit code 1
```
**Notify maintainers**

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- citrix_workspace
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/121552
