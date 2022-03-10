From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_libinput:_1.19.3_=E2=86=92_1.20.0?=
Date: Thu, 10 Mar 2022 11:34:53 +0000
Message-ID: <163554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163554
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

https://gitlab.freedesktop.org/libinput/libinput/-/releases/1.19.901
https://gitlab.freedesktop.org/libinput/libinput/-/releases/1.20.0

https://gitlab.freedesktop.org/libinput/libinput/-/compare/1.19.3...1.19.901
https://gitlab.freedesktop.org/libinput/libinput/-/compare/1.19.901...1.20.0

r-ryantm won't work for this update and we are back to fetchFromGitLab again :laughing:

(happy to drop the updateScript if anyone decide r-ryantm + repology is better for this package, I think `patchlevel-unstable` should work here since patchVersion haven't exceed 90 in stable releases so far)

> - High-resolution scroll is more reliable thanks to the inclusion of new heuristics
> - Better handling of BTN_TOOL_PEN on top of BTN_TOOL_RUBBER on graphics tablets that trigger a kernel bug
> - libinput doesn't handle joysticks and gamepads. The detection algorithm has been improved to avoid tagging some of those devices as keyboards
> - Improved clickpad detection
> - New quirks and bug fixing

###### Things done

- [x] Rebuilt my laptop on https://github.com/NixOS/nixpkgs/pull/163554/commits/aac2283c26f138ad43727aac9673fbe9b3d69dff and use it for a while

![屏幕截图 2022-03-14 16 17 16](https://user-images.githubusercontent.com/20080233/158132006-3b91b318-f7a8-43bb-a041-8b7d7a43ac66.png)


- On `x86_64-linux` (aac2283c26f138ad43727aac9673fbe9b3d69dff):
  - [x] built `libinput` with `documentationSupport`, `eventGUISupport`, `testsSupport` enabled
  - [x] built `nixosTests.libinput`, `xorg.xf86inputlibinput`, `touchegg`
  - [x] built `sway`, `nixosTests.sway`
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/163554
base-commit: d41fcfc34e327d0c09fd0770e56d0de4bf357797
