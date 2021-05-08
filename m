From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixosTests.privacyidea does not evaluate
Date: Sat, 08 May 2021 22:01:15 +0000
Message-ID: <122250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122250
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
```
nix-build -A nixosTests.privacyidea
attribute 'privacyidea' missing, at /home/user/h/nixpkgs/nixos/modules/services/security/privacyidea.nix:10:37
```
**To Reproduce**
```
nix-build -A nixosTests.privacyidea
```
**Expected behavior**
A clear and concise description of what you expected to happen.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

#122042

**Notify maintainers**

@Ma27 @globin

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: nixosTests.privacyidea
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/122250
