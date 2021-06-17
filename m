From: "herrmoltke" <herrmoltke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package Update Segfaults with 21.05 Channel
Date: Thu, 17 Jun 2021 13:00:22 +0000
Message-ID: <127211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127211
X-GitHub-Login: herrmoltke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
After changing my `nixos` channel from 20.09 to 21.05, `nixos-rebuild switch` results in a segmentation fault.

**To Reproduce**
Steps to reproduce the behavior:
1. Change `nixos` channel from 20.09 to 21.05
2. run `nixos-rebuild switch`

**Expected behavior**
The system successfully upgrades

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
- My OS is Linux 5.11.21-hardened1

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
- This command results in a segmentation fault, as well.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/127211
