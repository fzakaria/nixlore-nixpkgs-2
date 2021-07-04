From: "bast" <bast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] prompt to set root password has changed
Date: Sun, 04 Jul 2021 16:55:13 +0000
Message-ID: <129259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129259
X-GitHub-Login: bast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a change in the installation manual.

The manual mentions in
https://nixos.org/manual/nixos/stable/index.html#sec-installation-installing:
```
setting root password...
Enter new UNIX password: ***
Retype new UNIX password: ***
```

However, in the terminal I got:
```
setting root password...
New password: ***
Retype new password: ***
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/129259
base-commit: 2019f82e3ee5764ae2d63a53ef5a44310b7c7f77
