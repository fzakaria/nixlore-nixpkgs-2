From: "jmininger" <jmininger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: adobe-reader (acroreader) fails with `libgdk_pixbuf_xlib-2.0.so.0: cannot open shared object file`
Date: Sun, 30 Aug 2020 16:27:16 +0000
Message-ID: <96683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96683
X-GitHub-Login: jmininger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`nix-build nixpkgs -A adobe-reader` (where nixpkgs is on commit: f56bda0c0c6ccdd405398a0ab3a5cbc75aaad405), successfully builds, but the resulting executable fails with:
```
/nix/store/6nxqdwvrv1imn3rwj67xqh1abcavlajy-adobe-reader-9.5.5-1/libexec/adobe-reader/Reader/intellinux/bin/acroread: error while loading shared libraries: libgdk_pixbuf_xlib-2.0.so.0: cannot open shared object file: No such file or directory
```
on NixOS.

**To Reproduce**
`nix-build nixpkgs -A adobe-reader` (where nixpkgs is on commit: f56bda0c0c6ccdd405398a0ab3a5cbc75aaad405)

**Notify maintainers**
None iisted

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.54, NixOS, 20.09pre-git (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-19.09.2477.a7ceb2536ab, nixos-unstable-20.09pre223023.fce7562cf46"`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/96683
