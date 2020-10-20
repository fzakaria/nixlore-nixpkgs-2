From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qutebrowser doesn't start
Date: Tue, 20 Oct 2020 15:46:13 +0000
Message-ID: <101186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101186
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

After an upgrade to the latest nixos-unstable (https://github.com/NixOS/nixpkgs/commit/8133b9cb5f7c00d4fe31c8c2c4b525bc2650bfc0), I can't start qutebrowser anymore.

I get the following error:
```
Failed to create OpenGL context for format QSurfaceFormat
```

Searching in here came up with some similar issues, but none that matches mine exactly: 
- https://github.com/NixOS/nixpkgs/issues/85866
  This is similar, but in my case I can still run designer.
- https://github.com/NixOS/nixpkgs/issues/66755
  I can still run falcon.

When I do ``export QT_XCB_GL_INTEGRATION=none``, I can run qutebrowser, but some pages render really odd:
![screenshot_20201020_172525](https://user-images.githubusercontent.com/7645711/96610179-a0df1d80-12fb-11eb-9823-f8bd01cac3a1.png)

**To Reproduce**
Steps to reproduce the behavior:
1. upgrade to 21.03.git.e45da51fe31 (Okapi)
2. have qutebrowser in system pkgs
3. run qutebrowser


**Notify maintainers**
ping @jagajaga  @rnhmjoj  @dysinger  @ebzzry  

**Metadata**
- system: `"x86_64-linux"`
 - host os: `Linux 5.9.0, NixOS, 21.03.git.e45da51fe31 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(bart): `""`
 - channels(root): `"nixos-21.03pre247760.8133b9cb5f7, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/101186
