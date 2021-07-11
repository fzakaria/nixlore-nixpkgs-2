From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GoldenCheetah 3.5 fails to import data while upstream build works
Date: Sun, 11 Jul 2021 10:42:22 +0000
Message-ID: <129926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129926
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
In GoldenCheetah 3.5, the current NixOS build segfaults when importing a GPX trace, but the upstream AppImage of the same version succeeds.

**To Reproduce**
Steps to reproduce the behavior:

1. Create a new athlete profile
2. Click “Import data”
    Use [this GPX file](https://github.com/GoldenCheetah/GoldenCheetah/files/6760374/2021-07-04_17-16_Sun.gpx.zip) (unzip it first)
4. Date is recognized properly, press “Save”
5. The program hangs a few seconds at:
6. The program segfaults.

See https://github.com/NixOS/nixpkgs/pull/121373 and https://github.com/GoldenCheetah/GoldenCheetah/issues/3909 for more details

**Expected behavior**
The import succeeds

**Notify maintainers**

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.13.0, NixOS, 21.11-2021-07-11.45fc7d4 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - channels(root): `"nixos-21.11pre301414.45fc7d4a35c, overlay-personal"`
 - channels(eeva): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/129926
