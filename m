From: "dbeckwith" <dbeckwith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Sublime Text needs libcurl dependency
Date: Fri, 19 Nov 2021 14:18:49 +0000
Message-ID: <146635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146635
X-GitHub-Login: dbeckwith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
See sublimehq/sublime_text#5022. This also affects Sublime Merge.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Launch Sublime Text in the terminal with `sublime_text`
2. Observe warnings about failure to load from `libcurl.so`

### Expected behavior
Editor should launch without warnings

### Notify maintainers

@jtojnar @wmertens @demin-dmitriy @zimbatm @zookatron

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.77, NixOS, 21.05.4051.9e86f5f7a19 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.05.4051.9e86f5f7a19, nixos-unstable-21.11pre329341.9e70e9f732f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- sublime4
- sublime-merge
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/146635
