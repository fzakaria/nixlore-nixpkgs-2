From: "Jedsek" <Jedsek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gnome-extensions: Auto-Move-Windows doesn't work
Date: Sun, 10 Jul 2022 04:30:43 +0000
Message-ID: <180929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180929
X-GitHub-Login: Jedsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
This is a gnome extension that could move your app to a specified workspace when it starts.
It does not work.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `gnome-extensions prefs auto-move-windows@gnome-shell-extensions.gcampax.github.com`
2. Add `.desktop` file of a app and set its workspace number like `2`.
3. logout and login
4. start the app

### Expected behavior
I want the app move to the second workspace, but it just appears in the first workspace.

### Notify maintainers

@piegamesde

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.06 MiB download, 0.30 MiB unpacked):
  /nix/store/p3d2d5i526vsmdwiwchbcswy57gz7ipv-bash-interactive-5.1-p16-dev
copying path '/nix/store/p3d2d5i526vsmdwiwchbcswy57gz7ipv-bash-interactive-5.1-p16-dev' from 'https://mirror.sjtu.edu.cn/nix-channels/store'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.52, NixOS, 22.11 (Raccoon), 22.11pre389925.a5c867d9fe9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/180929
