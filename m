From: "sorpaas" <sorpaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/loki module lacks a deterministic uid/gid setting
Date: Thu, 14 Oct 2021 23:52:41 +0000
Message-ID: <141687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141687
X-GitHub-Login: sorpaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The `loki` user and group defined in `nixos/loki` module does not have a deterministic uid/gid setting.

### Steps To Reproduce

N/A

### Expected behavior

It should set a deterministic uid/gid via `config.ids.uids/gids.loki`.

### Screenshots

N/A

### Additional context

N/A

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.71, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5pre20211007_844dd90`
 - nixpkgs: `/run/current-system/nixpkgs`
```
Maintainer information:
```yaml
module: loki
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/141687
