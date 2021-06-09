From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mesa-demos: not all demos work
Date: Wed, 09 Jun 2021 03:51:18 +0000
Message-ID: <126301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126301
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
i noticed that many demos don't work

see list in `/nix/store/5bx1vwh2v9dxbz5dss3mllrx6q5b7l0n-mesa-demos-8.4.0/bin/`

```
[davidak@gaming:~]$ nix run nixpkgs.mesa-demos -c fire
[4 copied (23.3 MiB), 4.6 MiB DL]
Fire V1.5
Written by David Bucciarelli (tech.hmw@plus.it)
../data/s128.rgb: No such file or directory
File not found
Error reading a texture.
```

```
[davidak@gaming:~]$ dissolve
../data/bw.rgb: No such file or directory
File not found
Couldn't read ../data/bw.rgb
```

```
[davidak@gaming:~]$ drawpix
GL_VERSION = 4.6 (Compatibility Profile) Mesa 21.0.1
GL_RENDERER = AMD Radeon (TM) RX 480 Graphics (POLARIS10, DRM 3.40.0, 5.12.4, LLVM 11.1.0)
../data/girl.rgb: No such file or directory
File not found
Couldn't read ../data/girl.rgb
```

```
[davidak@gaming:~]$ bezier
This demo requires GL_ARB_geometry_shader4
```

```
[davidak@gaming:~]$ tunnel
Tunnel V1.5
Written by David Bucciarelli (tech.hmw@plus.it)
../data/tile.rgb: No such file or directory
File not found
Error reading a texture.
```

```
[davidak@gaming:~]$ tunnel2
Tunnel2 V1.0
Written by David Bucciarelli (tech.hmw@plus.it)
../data/tile.rgb: No such file or directory
File not found
Error reading a texture.
```

...

please test every demo and fix those that don't work.

it's not urgent for me, just to improve quality

**To Reproduce**
Steps to reproduce the behavior:
1. ...
2. ...
3. ...

**Expected behavior**
packaged programs work

**Additional context**
Add any other context about the problem here.

**Notify maintainers**
@andersk 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.12.4, NixOS, 21.05pre289526.7a1fbc38a4b (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.11`
 - channels(root): `"home-manager, nixos-21.05pre289526.7a1fbc38a4b, nixos-hardware, nixos-unstable-21.05pre289526.7a1fbc38a4b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/126301
