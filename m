From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Borgbackup `--prefix` deprecation
Date: Wed, 28 Sep 2022 11:26:37 +0000
Message-ID: <193315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193315
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
On 22.05 I'm seeing the following warning at the end of each backup:
```
Warning: "--prefix" has been deprecated. Use "--glob-archives 'yourprefix*'" (-a) instead.
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Configure borg with pruning

### Expected behavior
We should move away from deprecated options

### Notify maintainers

@dotlambda @flokli @globin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/193315
