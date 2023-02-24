From: "lasers" <lasers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KDE Plasma's Create a New Activity displays a black screen
Date: Fri, 24 Feb 2023 13:13:16 +0000
Message-ID: <218021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218021
X-GitHub-Login: lasers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

In Plasma5, when you open activity settings dialog, you get a black screen.

If I hover around, I'm able to see mouse pointer changing to text cursor somewhere in there. From there, I was able to figure out the first setting -- Give it a name. No idea about the rest. This is a bug and shouldn't be happening.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `Meta + Q` to bring up activities.
2. Click `Create activity...`
3. See your activity settings dialog.

### Expected behavior
This activity settings dialog should not be a black screen.

### Screenshots
![image](https://user-images.githubusercontent.com/852504/221184841-aa2cd151-1257-4c3f-9f75-e47d885e94dd.png)

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.94, NixOS, 23.05 (Stoat), 23.05pre456790.988cc958c57`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - channels(root): `"nixos"`
 - channels(chris): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/218021
