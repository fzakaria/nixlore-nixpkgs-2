From: "vigilancetech-com" <vigilancetech-com@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sauerbraten not saving settings
Date: Mon, 05 Jul 2021 20:18:42 +0000
Message-ID: <129364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129364
X-GitHub-Login: vigilancetech-com
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

When you fire up sauerbraten, it's supposed to save any options upon exit of the program.   It does not

**To Reproduce**
Steps to reproduce the behavior:
1. install sauerbraten
2. start the program with $ sauerbraten_client
3. select options from the menu
4. change any setting (e.g. game or music volume, or character name)
5. quit the program
6. restart it
7. check to see if your option is preseved

**Expected behavior**
A clear and concise description of what you expected to happen.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/129364
