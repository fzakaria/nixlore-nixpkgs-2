From: "flexagoon" <flexagoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qtile doesn't restart because the patch was removed
Date: Sun, 26 Sep 2021 20:35:58 +0000
Message-ID: <139568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139568
X-GitHub-Login: flexagoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
In #134836, the patch `0003-Restart-executable.patch` was removed. Without this patch, trying to restart qtile just kills it and goes to the display manager, closing all of your apps.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Log into qtile
2. Bind any key combination to `lazy.restart()`
3. Try to press this combination

### Expected behavior
Qtile restarts without closing any apps

### Screenshots
Qtile just quits and goes to the DM

### Notify maintainers
@jonringer @kamilchm 

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.13.19, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"nixos-21.11pre318500.51bcdc4cdaa"`
 - channels(flexagoon): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
module:
    services.xserver.windowManager.qtile
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/139568
