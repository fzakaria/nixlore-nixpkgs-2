From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tdesktop?: .telegram-desktop-wrapped crashes because of QT_QPA_PLATFORM=wayland, but normal telegram-desktop starts up fine
Date: Sun, 26 Feb 2023 04:32:41 +0000
Message-ID: <218370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218370
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
So, aside from what title says, I tried to join a Telegram chat or channel using the web interface (shows you a page for the user, chat or channel and shows a button to join it, which opens/triggers Telegram), but nothing happens. Checking logs, I get an error message that's essentially what the title says.

### Steps To Reproduce
Steps to reproduce the behavior:
1. try to joining something with Telegram's web interface
2. press the button to open or trigger Telegram
3. Nothing happens

### Expected behavior
Telegram either opens or receives the data and shows the user, group chat or channel so they can join

### Additional context 
I use Firefox currently as browser. Also tried it with Chrome and Gnome Web, same thing.

### Notify maintainers

@NickCao 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.10-zen2, NixOS, 22.11 (Raccoon), 22.11.2720.50c23cd4ff6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixos-22.11"`
 - channels(m911t): `"home-manager-22.11.tar.gz"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/218370
