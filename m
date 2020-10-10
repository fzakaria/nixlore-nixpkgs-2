From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: arduino: 'save as' dialog crashes with 'arduino: No GSettings schemas are installed on the system'
Date: Sat, 10 Oct 2020 09:33:28 +0000
Message-ID: <100137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100137
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The Arduino IDE works well for existing files, but when I try to save a new file or use 'Save as' the program crashes with:

```
(java:14796): GLib-GIO-ERROR **: 11:26:50.963: No GSettings schemas are installed on the system
/nix/store/p5bqkpq25vlj6m5ibm4ggraldr2lspdx-arduino-1.8.12/bin/arduino: line 35: 14796 Trace/breakpoint trap   (core dumped) "$JAVA" "${JAVA_OPTIONS[@]}" processing.app.Base "$@"
```

This is very similar to #21647

**To Reproduce**
Steps to reproduce the behavior:
1. open arduino
2. File->New
3. File->Save

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.9.0-rc5, NixOS, 21.03.git.daaa0e33505 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-20.03pre194293.2436c27541b"`
 - nixpkgs: `/home/aengelen/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/100137
