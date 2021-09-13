From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: telegram-desktop crashes on startup
Date: Mon, 13 Sep 2021 15:53:26 +0000
Message-ID: <137659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137659
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
telegram-desktop crashes on startup with segfault

### Steps To Reproduce
Steps to reproduce the behavior:
1. start `telegram-desktop`
2. experience:

```
error: : cannot open
error: : cannot open
error: : cannot open
qt.svg: Error while inflating gzip file: SVG format check failed
Aborted (Speicherabzug geschrieben)
```

### Expected behavior

Telegram starts


### Notify maintainers

@primeos 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.142, NixOS, 21.05.git.8b0b81dab17 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(m): `""`
 - channels(root): `""`
 - nixpkgs: `/var/src/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/137659
