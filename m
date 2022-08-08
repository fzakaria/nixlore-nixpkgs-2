From: "haizaar" <haizaar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Desktop shortcuts intermittently stop working since KDE 5.25
Date: Mon, 08 Aug 2022 02:23:57 +0000
Message-ID: <185619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185619
X-GitHub-Login: haizaar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Since KDE 5.25 landed in unstable a couple of months ago, desktop shortcuts like Alt-Tab, Ctrl-Alt-V, etc. occasionally stop working. 

E.g. sporadically Alt-Tab would stop functioning. It won't work for a minute or so and come back. Nothing shows up in `journalctl -f --user` during that time.

I'm running KDE on Wayland.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install NixOS unstable with KDE 
2. Try to use it

### Expected behavior
Alt-Tab should always work...


### Additional context
Discourse thread: https://discourse.nixos.org/t/global-hotkeys-shortcuts-intermittently-stop-working-in-new-plasma-5-25/20016

### Notify maintainers
CC @ttuegel @nyanloutre 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.19.0, NixOS, 22.11 (Raccoon), 22.11pre398017.93c57a98847`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(haizaar): `""`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/185619
