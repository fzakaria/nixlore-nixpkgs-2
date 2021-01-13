From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Black screen when turning on a display connected via DisplayPort
Date: Wed, 13 Jan 2021 15:26:23 +0000
Message-ID: <109289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109289
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Turning display off and on again result in black screen if X server is active.

**To Reproduce**
Steps to reproduce the behavior:
1. Be sure X server is running and active
2. Turn off the display
3. Turn the display on

Note the display works as expected if you switch to a VT before turning on the display.

**Expected behavior**
Turning on the display should not result in black screen.

**Additional context**

```
OpenGL renderer string: Radeon RX 580 Series (POLARIS10, DRM 3.40.0, 5.10.5, LLVM 11.0.0)
```

The `amdgpu` driver is used.

**Metadata**

Nixpkgs used:

```json
    "nixpkgs_2": {
      "locked": {
        "lastModified": 1610219734,
        "narHash": "sha256-hCsGe2nDz+SX4uO+lj0qPVcSGZdt52R9Yk5MOYs4djw=",
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "257cbbcd3ab7bd96f5d24d50adc807de7c82e06d",
        "type": "github"
      },
      "original": {
        "owner": "NixOS",
        "ref": "nixos-unstable",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/109289
