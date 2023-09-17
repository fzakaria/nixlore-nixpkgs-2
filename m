From: "KyleSanderson" <KyleSanderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ethtool can't set options for coalesce or ring sizes
Date: Sun, 17 Sep 2023 21:42:56 +0000
Message-ID: <255759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255759
X-GitHub-Login: KyleSanderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
There's no way to set these critical networking features on a NIC using nix.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Look for coalesce.
2. Find nothing.

### Expected behavior
The ability to set -G and -K options in a configuration file.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
These options are critical for networking performance.

### Notify maintainers
@Ericson2314 @infinisil @roberth @vcunat 

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.52, NixOS, 23.05 (Stoat), 23.05.3427.e5f018cf150e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/255759
