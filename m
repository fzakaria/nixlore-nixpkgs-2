From: "mbledkowski" <mbledkowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OnlyOffice do not launch due to GLIBCXX not found.
Date: Sat, 25 Feb 2023 12:36:32 +0000
Message-ID: <218238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218238
X-GitHub-Login: mbledkowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When trying to launch OnlyOffice, I get the following error:
```
/nix/store/fgsp7brxrj78r0sc714cg1rrajwdggz4-onlyoffice-desktopeditors-7.2.0/share/desktopeditors/DesktopEditors: /nix/store/fgsp7brxrj78r0sc714cg1rrajwdggz4-onlyoffice-desktopeditors-7.2.0/share/desktopeditors/converter/.system/libstdc++.so.6: version `GLIBCXX_3.4.30' not found (required by /nix/store/jlx2nfpi73sjb0f3096cly5ik8arw9k9-icu4c-72.1/lib/libicuuc.so.72)
```
NixOS config in `jupiter/etc/nixos` - https://github.com/mbledkowski/dotfiles

### Expected behavior
OnlyOffice launches.

### Notify maintainers
@nh2
@GTrunSec

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.12-zen1, NixOS, 23.05 (Stoat), 23.05pre456790.988cc958c57`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - channels(root): `"nixos, nixos-hardware"`
 - channels(mble): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/218238
