From: "jficz" <jficz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: safeeyes: `swayidle` not detected
Date: Mon, 10 Jul 2023 15:31:13 +0000
Message-ID: <242664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242664
X-GitHub-Login: jficz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
SafeEyes has swayidle support with the Smart Pause plugin but it doesn't work on NixOS because the `swayidle` binary is not found.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open SafeEyes settings
2. Click on Plugins
3. See image:

![safeeyes-swriteayidle](https://github.com/NixOS/nixpkgs/assets/10010448/41b2cdf9-9df7-4c9e-9172-a21eca979549)

### Expected behavior
The Smart Pause plugin should be working properly when `swayidle` is present in the profile (or on the system).

### Notify maintainers
@srghma

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.37, NixOS, 23.11 (Tapir), 23.11pre502741.408c0e8c15a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(user): `"home-manager"`
 - channels(root): `"nixos, nixos-hardware, stable-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/242664
