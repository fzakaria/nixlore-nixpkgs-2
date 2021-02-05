From: "emberdart" <emberdart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Android Studio: `bwrap: Can't find source path /System: No such file or directory`
Date: Fri, 05 Feb 2021 15:50:42 +0000
Message-ID: <112045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112045
X-GitHub-Login: emberdart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Opening Android studio just reports:
```
bwrap: Can't find source path /System: No such file or directory
```

**To Reproduce**
Steps to reproduce the behavior:
1. Open Android Studio

**Expected behavior**
Android Studio to be open

**Additional context**
Both canary and normal version do this.

**Notify maintainers**
@meutraa
@primeos

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.11, NixOS, 20.09.2947.2b9daa020d4 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-20.09.2947.2b9daa020d4, unstable-21.03pre267812.7cbec40a095"`
 - channels(dwd): `"home-manager-20.09, nixos-20.09.2947.2b9daa020d4, unstable-21.03pre267812.7cbec40a095"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
android-studio
androidStudioPackages.canary
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/112045
