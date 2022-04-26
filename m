From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pantheon: user accounts settings are missing from system settings
Date: Tue, 26 Apr 2022 18:38:26 +0000
Message-ID: <170461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170461
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I cannot find user accounts settings in Pantheon. That is, clicking on "User Accounts Settings..." in user/session applet (in the top right corner) opens System Settings, but there are no User Accounts Settings. In particular, i cannot change user profile picture.

### Steps To Reproduce
1. Activate Pantheon desktop.
2. Log in with Pantheon desktop.
3. Click on "User Accounts Settings..." in session menu (top right corner).

### Expected behavior
Should be able to access user accounts settings.

### Screenshots
![Screenshot from 2022-04-26 20 21 18](https://user-images.githubusercontent.com/712698/165367824-f64843d2-cdfc-43c4-90d1-9ee56e93dd71.png)

### Additional context

### Notify maintainers
@bobby285271 
@davidak 

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.111, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.337209.c254b8c915a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/170461
