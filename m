From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: install-grub.pl fails when / is tmpfs
Date: Thu, 30 Jul 2020 03:19:10 +0000
Message-ID: <94210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94210
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I'm attempting to migrate my root onto a tmpfs. When rebuilding the system, the system errors when switching configurations and the grub boot menu doesn't get properly updated. The exact error is:
```
Failed to get blkid info (returned 512) for / on none at /nix/store/...-install-grub.pl line 189.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/94210
