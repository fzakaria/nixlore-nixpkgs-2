From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: scipy doesn't build on Darwin
Date: Sun, 24 Apr 2022 21:16:15 +0000
Message-ID: <170143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170143
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

scipy doesn't build on Darwin right now (trunk).
Hydra: https://hydra.nixos.org/build/173999765

The error in Hydra seems to be some builder failure and not actually related to the issue.
It however fails as well when I try to build on my Mac. We should get rid of both issues.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Try to build `python39Packages.scipy`

### Expected behavior

It builds

### Additional context

I don't need this Python module myself but a lot of other packages depend on it.
This is currently the package with the most dependants (322) that fails so it'd be nice to have this cleaned up before ZHF starts.

### Notify maintainers

@NixOS/darwin-maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/issues/170143
