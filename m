From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Drop the automation for #118661
Date: Wed, 28 Jun 2023 10:07:51 +0000
Message-ID: <240314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240314
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
GitHub action for monitoring direct pushes to master generates random false positives with no true positives in recent memory

### Steps To Reproduce
Steps to reproduce the behavior:
1. Merge a PR using the GitHub button
2. Get slightly unlucky.
3. Get noise notification from the action.

### Expected behavior
Nothing after the merge.

### Screenshots
#118661 is full of references to the noise notifications.

### Notify maintainers

@domenkozar I guess?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/240314
