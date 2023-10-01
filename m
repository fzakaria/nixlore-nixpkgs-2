From: "kostek001" <kostek001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Couldn't open links in vscode/ium-fhs with Brave Browser in KDE Plasma.
Date: Sun, 01 Oct 2023 19:47:28 +0000
Message-ID: <258464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258464
X-GitHub-Login: kostek001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Couldn't open links in vscode/ium-fhs with Brave Browser in KDE Plasma.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Try to open link in vscode-fhs or vscodium-fhs
2. Confirm box will popup
3. After confirmation nothing happens

### Expected behavior
The link opens normally.

### Screenshots
Confirm box:
![image](https://github.com/NixOS/nixpkgs/assets/69671514/4fd50894-f076-45fe-8b44-6a695901256f)

### Additional context
**Solution:
Add execution rights to brave-browser.desktop.**

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.53, NixOS, 23.11 (Tapir), 23.11.20230917.970a59b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(kostek): `""`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/258464
