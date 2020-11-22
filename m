From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vm-test-run-boot-bios-usb blocker
Date: Sun, 22 Nov 2020 23:20:36 +0000
Message-ID: <104642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104642
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Build failure on hydra release-20.09
https://hydra.nixos.org/build/131059528

([blocker](https://hydra.nixos.org/build/131060533#tabs-summary))


**To Reproduce**

https://hydra.nixos.org/build/131059528

**Expected behavior**


**Screenshots**

**Additional context**

**Notify maintainers**

@edolstra @fpletz 

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
 - nixosTests.boot.biosUsb
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/104642
