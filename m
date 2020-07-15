From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pulseaudio-dlna is broken
Date: Wed, 15 Jul 2020 01:44:53 +0000
Message-ID: <93157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93157
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I run pulseaudio-dlna and it complains that a python dependency is missing:
```
tristan@luna:~$ pulseaudio-dlna
Traceback (most recent call last):
  File "/nix/store/qy4amvi5rm229pqwcdq46d3f8104a2xl-pulseaudio-dlna-2017-11-01/bin/.pulseaudio-dlna-wrapped", line 6, in <module>
    from pulseaudio_dlna.__main__ import main
  File "/nix/store/qy4amvi5rm229pqwcdq46d3f8104a2xl-pulseaudio-dlna-2017-11-01/lib/python2.7/site-packages/pulseaudio_dlna/__init__.py", line 21, in <module>
    import pkg_resources
ImportError: No module named pkg_resources
```
**To Reproduce**
Steps to reproduce the behavior:
1. install pulseaudio-dlna
2. run pulseaudio-dlna from the command line

**Expected behavior**
The program runs

**Notify maintainers**
@mogorman

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.7.8, NixOS, 20.03.2522.1a92d0abfcd (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.03.2522.1a92d0abfcd"`
 - channels(tristan): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/93157
