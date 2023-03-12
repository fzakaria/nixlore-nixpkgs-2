From: "MathiasSven" <MathiasSven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Discord Unread notification badge
Date: Sun, 12 Mar 2023 03:00:24 +0000
Message-ID: <220768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220768
X-GitHub-Login: MathiasSven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I never really noticed this until today, but apparently the discord task bar icon (if you have one, I am on KDE) is supposed to have a notification badge, I have included a screenshot.

### Expected behavior
The discord task bar icon should include a badge for the number of unread notifications

### Screenshots
![image](https://user-images.githubusercontent.com/24759037/224520366-98a6f5bb-824c-4184-a4a0-3cd6b0776b46.png)

### Additional context
Today I was setting up a `Kubuntu` system for someone else who was new to Linux, I installed Discord via flatpak, and then they asked me about the badge (since it is present on Windows but not on the [flatpak installed version](https://github.com/flathub/com.discordapp.Discord/issues/228)). From a little searching, it seems that Discord needs `libunity` to ba available in the system, so on Kubuntu this was fixed by doing `sudo apt-get install libunity-dev`.

Since `libunity` is already in `nixpkgs`, it might just be a matter of adding it to the `libPath`?

### Notify maintainers
@MP2E @devins2518 @Artturin @Infinidoge

### Metadata
```console
~ ✦❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.2-zen1, NixOS, 23.05 (Stoat), 23.05pre461539.c90c4025bb6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos"`
 - channels(mathiassven): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/220768
