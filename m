From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Slack: Screensharing broken (4.33.84/4.33.90)
Date: Mon, 11 Sep 2023 08:22:57 +0000
Message-ID: <254522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254522
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Try to screenshare in a huddle - when clicking screensharing icon slack crashes. Applied Option B of the mesa-fix already, tried with/without hardware-acceleration, with/without `--disable-gpu`-flag, with/without wayland-flags.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open Huddle in a channel
2. Try to screenshare
3. Slack will crash (because of segfault)

### Expected behavior
Screensharing working

### Additional context
Coredump: https://pastebin.com/FmLv4yEZ

### Notify maintainers
@mmahut
@maxeaubrey

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.1, NixOS, 23.11 (Tapir), 23.11.20230910.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/nix/store/jy6rzyvpsx43x0k0vwk9faymw4aa2y0m-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/254522
