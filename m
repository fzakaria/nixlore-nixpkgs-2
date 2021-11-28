From: "kiyayo" <kiyayo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Packages fail to update
Date: Sun, 28 Nov 2021 19:59:49 +0000
Message-ID: <147763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147763
X-GitHub-Login: kiyayo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Running sudo nixos-rebuild --upgrade on unstable doesn't upgrade packages

### Steps To Reproduce
Steps to reproduce the behavior:
1. ... Run sudo nixos-rebuild --upgrade
2. ...
3. ...

### Expected behavior
Packages should be upgraded

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
I tried switching to stable and rebooting still no luck.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.37, NixOS, 21.11pre292520.540dccb2aea (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.11`
 - channels(root): `"nixos-21.11pre333218.263ef4cc414"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/147763
