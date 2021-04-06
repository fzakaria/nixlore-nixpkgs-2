From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Notifications and other popups are treated like "normal" windows on Plasma Wayland
Date: Tue, 06 Apr 2021 08:42:07 +0000
Message-ID: <118650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118650
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When running Plasma Wayland,  notifications and krunner pop-downs are treated like first-class windows and therefore take focus and appear in the task manager.

This used to be an issue back in the day (https://bugs.kde.org/show_bug.cgi?id=365107) so this is in all likelyhood something we do (wrong) on our side.
    
**To Reproduce**
Steps to reproduce the behavior:
1. follow the steps in https://github.com/NixOS/nixpkgs/pull/117102 to get wayland running
2. log in to the plasma wayland session
3. wait for a notification or trigger krunner
4. observe the focus steal (for notifications) and appearance in the task manager

**Expected behavior**
Notifications and similar should not be treated as a regular window and therefore not show in task manager or receive focus (krunner should still have focus of course).

**Notify maintainers**
Cc: @NixOS/qt-kde 

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.11, NixOS, 21.05.git.d3ff65233f9M (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210326_dd77f71`
 - channels(root): `""`
 - channels(peter): `""`
 - nixpkgs: `/nix/store/w9zhp284bnx3f1ma6mdbsw008jpnq15v-nixpkgs_unstable`

References:
- https://github.com/NixOS/nixpkgs/pull/117102

---
GitHub: https://github.com/NixOS/nixpkgs/issues/118650
