From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnirehtet: newer rust breaks package
Date: Sun, 25 Dec 2022 23:03:07 +0000
Message-ID: <207750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207750
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
see this issue https://github.com/Genymobile/gnirehtet/issues/475

### Steps To Reproduce
Steps to reproduce the behavior:
1. install gnirehtet from 22.11 or unstable (22.05 still has a working version)
2. connect a smartphone and enable adb
3. `gnirehtet run`

### Additional context
it should suffice to build gnirehtet with rust 1.63 or older to fix the issue

### Notify maintainers
@symphorien 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
- host os: `Linux 6.0.12-zen1, NixOS, 23.05 (Stoat), 23.05pre435044.0f5996b524c`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.12.0`
- channels(qz): `"oldstable-22.05"`
- channels(root): `"nixos"`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/207750
