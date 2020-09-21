From: "ayr-ton" <ayr-ton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nodejs package with bad substitution error
Date: Mon, 21 Sep 2020 14:21:49 +0000
Message-ID: <98397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98397
X-GitHub-Login: ayr-ton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Trying to `nix-shell -p nodejs` inside MacOS Catalina is not working

**To Reproduce**
Steps to reproduce the behavior:
1. Install nix inside Mac OS Catalina
2. run `nix-shell -p nodejs`

**Current behavior**
Go the following error:

```
/nix/store/igxxil6llh8sz3wg4mm19hja98sfd7ms-cctools-binutils-darwin-wrapper-927.0.2/nix-support/setup-hook: line 134: ${cmd^^}${role_post}=${cmd}: bad substitution
```

**Expected behavior**
To be able to enter in a subshell with nodejs

**Additional context**
It was working as expected last week.

**Metadata**
```
these paths will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/1ljv8gbckfdpnznl920x912qb4qia9hp-nix-info
copying path '/nix/store/1ljv8gbckfdpnznl920x912qb4qia9hp-nix-info' from 'https://cache.nixos.org'...
/nix/store/igxxil6llh8sz3wg4mm19hja98sfd7ms-cctools-binutils-darwin-wrapper-927.0.2/nix-support/setup-hook: line 134: ${cmd^^}${role_post}=${cmd}: bad substitution
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/98397
