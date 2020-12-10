From: "clkamp" <clkamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: psautohints: Test broken on python38, aarch64
Date: Thu, 10 Dec 2020 14:21:17 +0000
Message-ID: <106558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106558
X-GitHub-Login: clkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
psautohints on python38, aarch64 is currently broken due to one test failing (see https://hydra.nixos.org/build/131988272).

This results in many packages not been build for aarch64, e.g. lightdm, ssdm.

Locally I override the tests, then at least also lightdm builds fine and I detected no bugs so far.

If there is any additional information needed, please tell me.

**Notify maintainers**
@sternenseemann 


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem (some of them)
attribute:
 - python38Packages.psautohint
 - lightdm
 - ssdm
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/106558
