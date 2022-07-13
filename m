From: "khaled" <khaled@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python310Packages.fs.x86_64-darwin fails to build on hydra
Date: Wed, 13 Jul 2022 21:53:02 +0000
Message-ID: <181404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181404
X-GitHub-Login: khaled
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
See the [hydra failure](https://hydra.nixos.org/build/183467684)

### Additional context
I noticed that the latest noto-fonts-emoji was not available in the cache.  Turns out this failed package build is the culprit.  

Offending PR:
https://github.com/NixOS/nixpkgs/pull/180892

### Notify maintainers
@fabaff

---
GitHub: https://github.com/NixOS/nixpkgs/issues/181404
