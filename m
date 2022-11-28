From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xdg-desktop-portal-validate-icon re-runs itself in sandbox using unwrapped binary
Date: Mon, 28 Nov 2022 20:20:28 +0000
Message-ID: <203506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203506
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
xdg-desktop-portal-validate-icon uses gdk-pixbuf to check icons, but it's not wrapped leading to the portal not accepting any icons for notifications

### Steps To Reproduce
Steps to reproduce the behavior:
1. Get a notification with an image via the notification portal

### Expected behavior
The image is displayed

### Screenshots
![изображение](https://user-images.githubusercontent.com/17829319/204372843-b1ea4aa6-e83f-456c-9a2d-f8ef71ae5e50.png)

### Notify maintainers
@jtojnar

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.7-zen1, NixOS, 22.11 (Raccoon), 22.11.19700101.dirty`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.11.0`
 - nixpkgs: `/etc/static/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/203506
