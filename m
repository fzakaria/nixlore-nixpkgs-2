From: "baronleonardo" <baronleonardo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: BUG: KDE: Fix osd dialog position
Date: Fri, 07 Oct 2022 18:48:45 +0000
Message-ID: <194962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194962
X-GitHub-Login: baronleonardo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After the upgrade to kde-frameworks-5.93 the osd volume indicator is displayed in the top left corner of the screen instead of being displayed in the center of the screen. (The bug is already solved on version 5.93.0-4)

### Steps To Reproduce
Steps to reproduce the behavior:
1. use the keyboard volume key to increase/decrease the volume.

### Expected behavior
the osd should be at the lower center of the sceen

### Additional context
- The bug discussion on reddit: https://www.reddit.com/r/kde/comments/u2rm04/volume_changes_showing_in_top_left_instead_of/ 
- The bug report itself: https://invent.kde.org/frameworks/plasma-framework/-/merge_requests/509

### Notify maintainers
@peterhoeg 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.71, NixOS, 22.05 (Quokka), 22.05.3450.78342239aac`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/194962
