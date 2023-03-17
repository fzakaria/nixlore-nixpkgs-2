From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KDE - Window Manager page in Info Center
Date: Fri, 17 Mar 2023 23:46:17 +0000
Message-ID: <221735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221735
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
KDE - Window Manager page in Info Center does not find qdbus

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open Info Center
2. Open Graphics tab
3. Open Window Manager tab

### Expected behavior
Window Manager information displayed

### Screenshots
![image](https://user-images.githubusercontent.com/10415894/226070418-13d39cdb-4619-494b-b1f3-2043290b38ba.png)

### Notify maintainers

@ttuegel @nyanloutre

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.102, NixOS, 22.11 (Raccoon), 22.11.3184.9b8e5abb183`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(aroun): `""`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/221735
