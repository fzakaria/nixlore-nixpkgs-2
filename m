From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tests.kernel-config fails
Date: Mon, 17 May 2021 13:25:20 +0000
Message-ID: <123368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123368
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
```
nixpkgs]$ nix-build -A tests.kernel-config
warning: unknown setting 'experimental-features'
error: The option `settings.NIXOS_TEST_BOOLEAN.tristate' has conflicting definition values:
- In `structuredExtraConfig': "n"
- In `structuredExtraConfig': "y"
(use '--show-trace' to show detailed location information)
```
**To Reproduce**
Steps to reproduce the behavior:
1. `nix-build -A tests.kernel-config`
2. ...
3. ...

**Expected behavior**
Successful build (test)

**Additional context**

Can't evaluate a meta attribute either.

May have been broken by #84032

**Notify maintainers**

@teto @thoughtpolice

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: tests.kernel-config
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/123368
