From: "Ashvith10" <Ashvith10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Touchpad stops working after sleep in gnome-shell `44.4` (possibly in higher versions as well)
Date: Fri, 22 Sep 2023 15:36:49 +0000
Message-ID: <256715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256715
X-GitHub-Login: Ashvith10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After updating to version 44.4 of the GNOME Shell, I've noticed that the touch pad stops working after the laptop is put to sleep.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Boot to OS
2. Let it sleep for a while
3. Touch pad does not work, unless the toggle is disabled and then re-enabled from the gnome-settings app under the "Mouse and touch-pad" section

### Expected behavior
Touchpad should not stop working, even after sleep.

### Screenshots
\-

### Additional context
I have requested to update gnome-shell to 44.4 in #253301

### Notify maintainers

@jtojnar
@bobby285271
@hedning
@dasj19
@maxeaubrey

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.53, NixOS, 23.11 (Tapir), 23.11pre526521.970a59bd19ef`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(ashvith): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/256715
