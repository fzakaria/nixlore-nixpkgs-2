From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pythonPackages.debugpy fails to build with Python 3
Date: Wed, 18 Nov 2020 03:52:48 +0000
Message-ID: <104125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104125
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The Python 3 builds of debugpy started failing due to a change in one of the dependencies:
https://hydra.nixos.org/eval/1627728?filter=debugpy&compare=1627648&full=#tabs-still-fail.

I've started bisecting the history to try to narrow down the cause.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: python37Packages.debugpy, python38Packages.debugpy
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/104125
