From: "Dehumanizer77" <Dehumanizer77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: snipe-it package not working in NixOS 22.11
Date: Mon, 12 Dec 2022 15:36:54 +0000
Message-ID: <205791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205791
X-GitHub-Login: Dehumanizer77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The package snipe-it builds correctly in NixOS 22.11, but it doesn't work, most probably because Snipe-IT v6.0.13 lists PHP >= 7.4 < v8.1.2, but 22.11 does have PHP 8.1.3 as default.

### Steps To Reproduce
Steps to reproduce the behavior:
1. enable snipe-it module by services.snipe-it.enable = true;
2. the snipe-it-setup service fails with an error

### Expected behavior
snipe-it-setup service finishes successfully

### Additional context
The maintainer of the package (Yaya) is currently on a sick leave and cannot investigate on the issue at the moment, but has acknowledged the problem. It would be nice if someone else could take a look at the problem.

### Notify maintainers
@yayayayaka

---
GitHub: https://github.com/NixOS/nixpkgs/issues/205791
