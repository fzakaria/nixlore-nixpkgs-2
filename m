From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pantheon: screenshots are darker when selecting the area
Date: Tue, 13 Oct 2020 18:12:12 +0000
Message-ID: <100434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100434
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When i create a screenshot using PRINT key, it's as expected.

![Screenshot from 2020-10-13 20-05-36](https://user-images.githubusercontent.com/91113/95898699-bb5f4700-0d8f-11eb-8ffe-c68384fd2e0b.png)

But when i select an area, it is darker.

![Screenshot from 2020-10-13 20-02-05](https://user-images.githubusercontent.com/91113/95898739-cca85380-0d8f-11eb-9c8f-363373c2c0c6.png)

Not when i select a window.

![Screenshot from 2020-10-13 20-08-27](https://user-images.githubusercontent.com/91113/95898791-df228d00-0d8f-11eb-99f9-8ce2da713332.png)

**To Reproduce**
Steps to reproduce the behavior:
1. use pantheon desktop
2. snapshot using SHIFT + PRINT
3. see snapshot

**Expected behavior**
image not altered

**Additional context**
was not an issue in 20.03

**Notify maintainers**
@worldofpeace 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.8.13, NixOS, 20.09beta992.7badbf18c45 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"home-manager-20.09, nixos-20.09beta992.7badbf18c45, nixos-hardware, nixos-unstable-21.03pre246062.420f89ceb26"`
 - nixpkgs: `/home/davidak/.cache/nixpkgs-review/pr-99931/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/100434
