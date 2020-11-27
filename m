From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: microcodeIntel update makes ASUS UX305CA unbootable
Date: Fri, 27 Nov 2020 19:55:22 +0000
Message-ID: <105172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105172
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Computer shows GRUB boot menu, upon selection of NixOS entry, the screen stays blank indefinitely.

**To Reproduce**
1. Buy ASUS UX305CA laptop
2. Update to NixOS 20.09 (any commit since c89ffdc56d3f8147305ad628745f7c0ef2356c20) *OR* NixOS unstable (any commit since a79902f23e9c84a0b6c389f75a91f103e1ef0e5e)
3. Reboot

**Expected behavior**
The OS should be able to boot

**Additional context**
I spent a bit of time reducing this to a single commit. I have this issue on `master` and `release-20.09`.
The Intel microcode updates in the above commits seem to cause the issue.

**Notify maintainers**
@mweinelt 

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - microcodeIntel
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/105172
