From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qgis fails to build with "error: 'QVariant sipQgsSettingsEntryColor::convertToVariant(const QVariant&) const' marked 'override', but does not override" and other errors
Date: Mon, 17 Oct 2022 15:02:23 +0000
Message-ID: <196432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196432
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build `qgis` (or, more specifically, `qgis-unwrapped`):
   ```bash
   nix build /nix/store/8hjjm962r6mrhbqdnpcirfxcckaw82sg-qgis-unwrapped-3.26.2.drv
   ```

### Build log
see [this Gist](https://gist.github.com/das-g/7028006c2e326a636f56ecdbd6225a40)

### Additional context
This is on `nixos-unstable`, but `master` currently (814dbe2a4f33e46bf76e57347b885766ed0c38a1) has has the same problem ([log](https://gist.github.com/das-g/9a97e7e8078800b40dff83148be347ff)).

### Notify maintainers
@lsix, @sikmir, @erictapen, @willcohen

### Metadata
Result of `nix-shell -p nix-info --run "nix-info -m"`:
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.74, NixOS, 22.11 (Raccoon), 22.11pre417962.83b198a2083`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos"`
 - channels(das-g): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/196432
