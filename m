From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Modprobe completion doesn't work in zsh
Date: Mon, 02 Aug 2021 07:05:21 +0000
Message-ID: <132387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132387
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`modprobe` completion is broken in zsh.

### Steps To Reproduce
Type `modprobe ` and then press TAB (or whatever triggers completion). You will see:
```
➜ modprobe
_modutils:102: no such file or directory: /lib/modules/5.13.5-zen1/modules.alias
_modutils:102: no such file or directory: /lib/modules/5.13.5-zen1/modules.alias
_modutils:102: no such file or directory: /lib/modules/5.13.5-zen1/modules.alias
```

### Expected behavior
Completion shows list of available modules.

### Notify maintainers
@pSub

### Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.13.5-zen1, NixOS, 21.05.20210731.11c6620 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210707_02dd6bb`
 - channels(root): `"nixos-21.05.1970.11c662074e2"`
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
GitHub: https://github.com/NixOS/nixpkgs/issues/132387
