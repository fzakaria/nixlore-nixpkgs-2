From: "mabl" <mabl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linuxKernel.packages.linux_zen.ddcci-driver 6.4.1 fails to build.
Date: Fri, 14 Jul 2023 16:00:26 +0000
Message-ID: <243506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243506
X-GitHub-Login: mabl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

linuxKernel.packages.linux_zen 6.4.1 fails to build with ddcci-driver, presumably because of  https://gitlab.com/ddcci-driver-linux/ddcci-driver-linux/-/issues/34.

```
/build/source/ddcci/ddcci.c:43:34: error: macro "DEFINE_SEMAPHORE" requires 2 arguments, but only 1 given
   43 | static DEFINE_SEMAPHORE(core_lock);
```

### Steps To Reproduce

Vuild linuxKernel.packages.linux_zen.ddcci-driver

### Notify maintainers

@erdnaxe 

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.1-zen1, NixOS, 23.05 (Stoat), 23.05.1748.e11142026e2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos-23.05, nixos-unstable"`
 - channels(mabl): `"home-manager-23.05.tar.gz, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/243506
