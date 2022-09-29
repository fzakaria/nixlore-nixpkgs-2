From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: epiphany: no WebGL2 support
Date: Thu, 29 Sep 2022 23:10:01 +0000
Message-ID: <193601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193601
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I tested https://thirdroom.io/login and got some errors:

> Incompatible Browser
> 
> This may be happening because of following reason(s):
> * No SharedArrayBuffer found.
> * No webGL2 support found.
> * WebGL2 Hardware acceleration is disabled.
> * WebRTC is not supported.

It is supported in Safari, which also uses WebKit. Can we do something to support it as well?

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open https://thirdroom.io/login in epiphany

### Expected behavior
No errors

### Additional context
It is not an issue with Epiphany itself.

https://gitlab.gnome.org/GNOME/epiphany/-/issues/1618

There is the build time option `ENABLE_WEBGL2`, maybe it is needed.

https://github.com/WebKit/WebKit/search?p=1&q=ENABLE_WEBGL2

>Currently we are working to finish support for WebAudio and WebRTC.

`ENABLE_SHARED_ARRAY_BUFFER`

https://webkitgtk.org/

### Notify maintainers
@jtojnar 

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.68, NixOS, 22.05 (Quokka), 22.05.3284.b542cc75fa0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"home-manager-22.05.tar.gz, nixos-22.05, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/193601
