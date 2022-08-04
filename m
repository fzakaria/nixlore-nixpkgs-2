From: "SamLukeYes" <SamLukeYes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode-fhs lacks a convenient way to define custom command line flags in configuration.nix
Date: Thu, 04 Aug 2022 13:58:34 +0000
Message-ID: <185138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185138
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
For Chromium, there's a convenient way to define custom flags through `nixpkgs.config.chromium.commandLineArgs`. However, there doesn't seem to be a similar option for `vscode-fhs`. I tried setting `nixpkgs.config.vscode-fhs.commandLineArgs` to "--touch-events", but touchscreen scrolling is not enabled when starting VSCode from desktop launcher, while running `code --touch-events` in console works as expected. 

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set `nixpkgs.config.vscode-fhs.commandLineArgs` to "--touch-events"
2. Start VSCode from desktop launcher
3. Drag on the editor area through touchscreen

### Expected behavior
The editor should scroll as I drag.

### Notify maintainers
@eadwu @Synthetica9 @maxeaubrey @bobby285271 

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.58, NixOS, 22.11 (Raccoon), 22.11pre397203.12363fb6d89`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(yes): `"nixpkgs"`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/185138
