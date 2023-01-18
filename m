From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vlc: DLNA/uPnP client doesn't work or detect anything
Date: Wed, 18 Jan 2023 16:08:07 +0000
Message-ID: <211419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211419
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `rclone serve dlna somewhere`
2. Open VLC
3. Click "Universal Plug'n'play"

### Expected behavior
Server detection and when I click twice it shows the directory structure

### Screenshots
![Captura de tela_2023-01-18_13-05-34](https://user-images.githubusercontent.com/15693688/213226972-dc29372a-979a-449c-8600-66b4f6ef5b52.png)

### Additional context
Works flawlessly in VLC for Android

### Notify maintainers

@AndersonTorres

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
lucasew@riverwood ~ 0$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.15, NixOS, 22.11 (Raccoon), 22.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - nixpkgs: `/etc/flake/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/211419
