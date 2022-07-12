From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Telegram on Wayland doesnt use system cursor theme.
Date: Tue, 12 Jul 2022 01:29:24 +0000
Message-ID: <181176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181176
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
On Wayland (with QT_QPA_PLATFORM=wayland), Telegram doesn't use the system cursor theme.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open Wayland with QT_QPA_PLATFORM=wayland set
2. notice how the cursor doesn't use the system's cursor theme and instead uses a simple, small black cursor theme

### Expected behavior
Telegram on wayland should use the system's cursor theme.


### Screenshots
![Screenshot from 2022-07-11 20-22-13](https://user-images.githubusercontent.com/78878262/178387834-feb652ba-27fb-4c73-b954-41f904801f63.png)
![Screenshot from 2022-07-11 20-22-46](https://user-images.githubusercontent.com/78878262/178387838-17400847-0810-46be-bc2d-c4cc3417ab4a.png)
Here it's on wayland
![Screenshot from 2022-07-11 20-23-43](https://user-images.githubusercontent.com/78878262/178387886-34828b46-353d-46a3-b778-bdf3e5f28856.png)
![Screenshot from 2022-07-11 20-23-46](https://user-images.githubusercontent.com/78878262/178387890-e9dbfd44-d040-49d2-9391-15a7abf5d50e.png)
Here it's on Xwayland.


### Additional context
Also just noticed that it only renders like half the cursor or 75% of the cursor, but screenshots seem to make the cursor render correctly. 

### Notify maintainers
@oxalica 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.10-zen1, NixOS, 22.11 (Raccoon), 22.11pre390948.5f43d8b088d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/181176
