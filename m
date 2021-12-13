From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mousai: Missing icons
Date: Mon, 13 Dec 2021 10:00:49 +0000
Message-ID: <150516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150516
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The application mousai (v. 0.6.6) is missing various icons and doesn't display them correctly

### Steps To Reproduce
Steps to reproduce the behavior:
1. nix-shell -p mousai --run "mousai"

### Expected behavior
Icons should be present.

### Screenshots
![image](https://user-images.githubusercontent.com/757752/145790887-03288432-3604-43c9-a20a-bf6ca4b0a711.png)

### Notify maintainers
@dotlambda

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.81, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - channels(root): `"nixos-21.11.334247.573095944e7, unstable-22.05pre337103.581d2d6c9cd"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/150516
