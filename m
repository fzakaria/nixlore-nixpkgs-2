From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python2Packages.gsd
Date: Fri, 11 Sep 2020 12:42:50 +0000
Message-ID: <97769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97769
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
While working on ZHF, I found the package `pythonPackages.gsd`. its situation is really strange:

- Since 697be75 @jonringer inroduced a specific version freeze to continue tu support python2
- A few days later d1a46d4 @FRidh changed the version to one that doesn't work with python2 (I suspect a bulk update)

Now python2 is EOL and apparently noone complained about this variation being broken.

2 solutions to fix the hydra failure:

- Revert partially @FRidh commit to get a working gsd package for python2
- Remove this freeze for this package and disable it for python2

I personally prefer the second one, but I can do one or the other, which one is the best for you ?

**Notify maintainers**

cc @costrouc

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - python2Packages.gsd
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/97769
