From: "tv42" <tv42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Chrome <98.0.4758.102 being exploited in the wild (CVE-2022-0609)
Date: Wed, 16 Feb 2022 15:21:23 +0000
Message-ID: <160338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160338
X-GitHub-Login: tv42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

> Google is aware of reports that an exploit for CVE-2022-0609 exists in the wild.

https://chromereleases.googleblog.com/2022/02/stable-channel-update-for-desktop_14.html

### Steps To Reproduce

1. `ls -l $(which google-chrome-stable)` -> `/nix/store/q8sbdvzfhj5qq87jci9lcmnf1hf9g2gc-google-chrome-98.0.4758.80/bin/google-chrome-stable`
```
nix search nixpkgs google-chrome
* legacyPackages.x86_64-linux.google-chrome (98.0.4758.80)
  A freeware web browser developed by Google
```
### Expected behavior

To see version with the fixes, 98.0.4758.102

### Notify maintainers

@primeos

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.22, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - channels(root): `"nixos-21.11pre333218.263ef4cc414"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/160338
