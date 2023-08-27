From: "dag-h" <dag-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam fails to start, wrong permissions on bootstrap.tar.xz
Date: Sun, 27 Aug 2023 16:45:02 +0000
Message-ID: <251811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251811
X-GitHub-Login: dag-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Steam fails to start with the following message
```
cp: cannot create regular file '/home/dag/.local/Steam/bootstrap.tar.xz': Permission denied
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run `steam`

### Expected behavior
Steam starts properly.

### Additional context
Removing the file allows Steam to start once, then fails with the same error on next startup.

### Notify maintainers
@jagajaga @jonringer 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.11, NixOS, 23.11 (Tapir), 23.11.20230819.d680ded`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/nix/store/s4jqyj35hii03rs7j5n6vn7gpgp6ja81-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/251811
