From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Failed assertions: `security.pam.zfs.enable` requires enabling ZFS
Date: Mon, 15 May 2023 10:02:20 +0000
Message-ID: <232014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232014
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Just tried to update my system and ran into:

```
       Failed assertions:
       - `security.pam.zfs.enable` requires enabling ZFS (`boot.zfs.enabled` or `boot.zfs.enableUnstable`).
```

Presumably related to https://github.com/NixOS/nixpkgs/pull/228956 ?

### Notify maintainers

@tensor5 @RaitoBezarius 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.1, NixOS, 23.05 (Stoat), 23.05.20230509.6868845`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.0`
 - channels(frijters): `""`
 - channels(root): `""`
 - nixpkgs: `/etc/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/232014
