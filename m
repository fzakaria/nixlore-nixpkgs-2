From: "tg-x" <tg-x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kodi fails to start due to libEGL glibc version mismatch
Date: Tue, 13 Apr 2021 12:34:23 +0000
Message-ID: <119329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119329
X-GitHub-Login: tg-x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

kodi & kodi-wayland fails to start on nixos-20.09

when installed from nixpkgs-unstable, it works fine

**To Reproduce**

```
> nix-env -iA nixos.kodi-wayland

> kodi
libEGL warning: MESA-LOADER: failed to open i965: /nix/store/0c7c96gikmzv87i7lv3vq5s1cmfjd6zf-glibc-2.31-74/lib/libc.so.6: version `GLIBC_2.32' not found (required by /run/opengl-driver/lib/dri/i965_dri.so) (search paths /run/opengl-driver/lib/dri)

libEGL warning: MESA-LOADER: failed to open swrast: /nix/store/0c7c96gikmzv87i7lv3vq5s1cmfjd6zf-glibc-2.31-74/lib/libc.so.6: version `GLIBC_2.32' not found (required by /run/opengl-driver/lib/dri/swrast_dri.so) (search paths /run/opengl-driver/lib/dri)

ERROR: Unable to create GUI. Exiting
```

**Notify maintainers**

@domenkozar @titanous @edwtjo @peterhoeg @sephalon

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.104, NixOS, 21.05pre275813.c5147860e23 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixpkgs-21.05pre278688.c0e88185200, nixos-20.09.3451.aceb539221d, nixos-unstable-21.05pre275822.916ee862e87"`
 - nixpkgs: `/root/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/119329
