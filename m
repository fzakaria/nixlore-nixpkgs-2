From: "ryanswrt" <ryanswrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ledger-Live-Desktop crashes when opening filepicker without gtk deps
Date: Sat, 12 Dec 2020 10:56:15 +0000
Message-ID: <106733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106733
X-GitHub-Login: ryanswrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Currently, when opening the filepicker in `ledger-live-desktop` the application crashes with a ```(ledger-live-desktop:12516): GLib-GIO-ERROR **: 14:14:57.402: No GSettings schemas are installed on the system``` error if not in a gtk based DE / don't have gtk dependencies installed.

**To Reproduce**
Steps to reproduce the behavior:
1. Launch `ledger-live-desktop` in a non-gtk DE
2. Open filepicker (for example, when encountering an error connecting your ledger device)
3. Crash

**Expected behavior**
The filepicker to open and the application to not crash

**Screenshots**
NA (other than the error in the terminal that has already been provided)

**Additional context**
I have a PR fixing this issue here - https://github.com/NixOS/nixpkgs/pull/106711 but am new to Nix so can't review other PRs / get it over the line with test etc.

**Notify maintainers**
@thedavidmeister @nyanloutre @RaghavSood @Th0rgal 

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.9.12, NixOS, 20.09.2155.99f8282a658 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.9`
 - channels(root): `"home-manager-20.09, nixos-20.09.2155.99f8282a658, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: NA?
# a list of nixos modules affected by the problem
module: NA?
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/106733
