From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OfBorg does not run nix-build -A tests
Date: Mon, 17 May 2021 13:30:02 +0000
Message-ID: <123369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123369
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Problems like #123368 and #123228 go unchecked.

**NB**: this is _not_ `passthru.tests`, but `pkgs.tests` aka `pkgs/tests`

**To Reproduce**
Steps to reproduce the behavior:
1. Break a test in pkgs/tests
2. Create a PR
3. Observe that OfBorg does not fail

**Expected behavior**
OfBorg evaluates the `tests` attribute as well.

This *may* be achievable with `recurseIntoAttrs`. I'm not intimately familiar with OfBorg.

**Screenshots**

**Additional context**

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: tests
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/123369
