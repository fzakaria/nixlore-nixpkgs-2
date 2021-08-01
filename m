From: "yisraeldov" <yisraeldov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Shutter fails to build.
Date: Sun, 01 Aug 2021 15:30:30 +0000
Message-ID: <132324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132324
X-GitHub-Login: yisraeldov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Shutter fails to build, looks like an issue with Imagemagick.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -p shutter`


### Expected behavior
Expect that it should build, it was working on my last generation.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@bjornfor
### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.13.4, NixOS, 21.05.1970.11c662074e2 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"nixos-21.05.1970.11c662074e2, home-manager-21.05, nixos-unstable-21.11pre304061.dd14e5d78e9"`
 - channels(yisraeldov): `"nixos-21.05.1669.973910f5c31"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```
Probably related to #132237

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132324
