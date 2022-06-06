From: "idontgetoutmuch" <idontgetoutmuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3.9-jupyterlab_server-2.12.0 tests failing
Date: Mon, 06 Jun 2022 09:06:29 +0000
Message-ID: <176525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176525
X-GitHub-Login: idontgetoutmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The package is marked as broken and when I try `export NIXPKGS_ALLOW_BROKEN=1` I get

```
error: builder for '/nix/store/9an4yg7msjf49qn10d0nxcq2jn4dnrfl-python3.9-jupyterlab_server-2.12.0.drv' failed with exit code 1;
```

### Steps To Reproduce
Steps to reproduce the behavior:
1.

```
git log --oneline -1
c8c9a5b0218 (HEAD -> master, origin/master, origin/HEAD) Merge pull request #176504 from r-ryantm/auto-update/python3.10-smbus2
```
2.

```
nix-shell -I nixpkgs=/Users/dom/nixpkgs -p python3Packages.jupyterlab_server
```

### Expected behavior
The package should install and work.

### Notify maintainers
@Mindavi 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.5.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.9.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/176525
