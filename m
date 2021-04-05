From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python38Packages.weasyprint: broken tests
Date: Mon, 05 Apr 2021 21:05:31 +0000
Message-ID: <118625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118625
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Seems to be missing/incorrect fonts used during testing.

**To Reproduce**
Steps to reproduce the behavior:
1. https://hydra.nixos.org/job/nixpkgs/trunk/python38Packages.weasyprint.x86_64-linux
2. `nix build https://github.com/NixOS/nixpkgs/archive/master.tar.gz#python38Packages.weasyprint -L`

**Expected behavior**
passed tests, successful build

**Additional context**
Attempted to add fonts via the FONTCONFIG_FILE variable which did make a few of the font tests pass, but could not figure out how to make the rest pass.

Looked at Cairo, but it seems 1.16.0 is exactly what is needed for weasyprint.

Maintainer information:
```yaml
python38Packages.weasyprint
sourcehut.metasrht
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/118625
