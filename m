From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: plex-media-player is unable to initialize OpenGL
Date: Sat, 15 May 2021 22:29:45 +0000
Message-ID: <123173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123173
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Unable to open `plex-media-player` due to OpenGL issues.

**To Reproduce**
Steps to reproduce the behavior:
1. Add `plex-media-player` to `environment.systemPackages`
2. Open `plex-media-player`
3. Errors with "Could not initialize OpenGL"

**Expected behavior**

`plex-media-player` works

**Screenshots**

![Screenshot from 2021-05-15 15-20-31](https://user-images.githubusercontent.com/1358764/118379697-27f22c80-b591-11eb-8a6d-9baa42690bcc.png)

**Additional context**

Output from `glxinfo | grep OpenGL`
OpenGL vendor string: Intel
OpenGL renderer string: Mesa Intel(R) HD Graphics 630 (KBL GT2)
OpenGL core profile version string: 4.6 (Core Profile) Mesa 21.0.1
OpenGL core profile shading language version string: 4.60
OpenGL core profile context flags: (none)
OpenGL core profile profile mask: core profile
OpenGL core profile extensions:
OpenGL version string: 4.6 (Compatibility Profile) Mesa 21.0.1
OpenGL shading language version string: 4.60
OpenGL context flags: (none)
OpenGL profile mask: compatibility profile
OpenGL extensions:
OpenGL ES profile version string: OpenGL ES 3.2 Mesa 21.0.1
OpenGL ES profile shading language version string: OpenGL ES GLSL ES 3.20
OpenGL ES profile extensions:

**Notify maintainers**

`plex-media-player` has no maintainers.

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

- system: `"x86_64-linux"`
- host os: `Linux 5.11.16-hardened1, NixOS, 21.05.20210512.65d6153 (Okapi)`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.4pre20210503_6d2553a`
- nixpkgs: `/nix/store/nslsx3573asj0clfyl4l7kgf9v7k53nl-source`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/123173
