From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hedgedoc manage_users looks for a git repository, fails to start
Date: Thu, 01 Sep 2022 02:32:15 +0000
Message-ID: <189213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189213
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```
$ manage_users 
fatal: not a git repository (or any of the parent directories): .git
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. nix-shell -p hedgedoc
2. manage_users

### Expected behavior
manage_user runs.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/189213
