From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mesa 21.0: VAAPI recording broken
Date: Tue, 18 May 2021 03:26:21 +0000
Message-ID: <123446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123446
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

VAAPI records repeated frames (see upstream bug report).

upstream fix: https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/9995

**To Reproduce**
Steps to reproduce the behavior:
1. ... open OBS
2. ... try recording using VAAPI (possible AMD hardware required?)
3. ... watch replay

**Expected behavior**
full FPS.

**Notify maintainers**

@primeos @vcunat

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/123446
