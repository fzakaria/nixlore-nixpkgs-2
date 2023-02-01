From: "Freed-Wu" <Freed-Wu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: snapper miss its bash completion
Date: Wed, 01 Feb 2023 14:42:51 +0000
Message-ID: <213993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213993
X-GitHub-Login: Freed-Wu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
<https://github.com/openSUSE/snapper/blob/master/scripts/bash-completion.bash> snapper has a bash completion which should be packaged together.

### Steps To Reproduce
Steps to reproduce the behavior:
1. press `snapper <TAB>`, no any completion

### Expected behavior
has completion

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/213993
