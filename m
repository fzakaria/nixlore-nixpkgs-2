From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dockerTools: prune and improve examples
Date: Wed, 29 Sep 2021 12:49:46 +0000
Message-ID: <139895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139895
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The dockerTools examples are bad.

 - It has too many examples that are really only test cases and
 - it abuses `contents` in one or more instances. It is for adding to the filesystem root, not for adding/combining packages. Use `buildEnv` for that.

### Expected behavior

Examples are correct, representative and focused.
Test cases are in a separate file.
The examples are still tested.

### Notify maintainers

@roberth @utdemir

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
 - dockerTools
 - dockerTools.examples
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/139895
