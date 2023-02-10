From: "shyim" <shyim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mysql-shell does not start and exits with SIGKILL
Date: Fri, 10 Feb 2023 08:29:35 +0000
Message-ID: <215652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215652
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I installed `mysql-shell` and any command ends in an SIGKILL

### Steps To Reproduce
1. `nix-shell -p mysql-shell`
2. `mysql-sh`
3. fish: Job 1, 'mysqlsh' terminated by signal SIGKILL (Forced quit)


### Expected behavior
It works

### Notify maintainers

@aaronjheng 

### Metadata

```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.3.0, macOS 13.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.13.2`
 - channels(root): `"nixpkgs"`
 - channels(shyim): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/215652
