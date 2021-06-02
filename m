From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xscreensaver 6.00 no longer shows the "New Login" button
Date: Wed, 02 Jun 2021 20:09:50 +0000
Message-ID: <125420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125420
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

xscreensaver 5.44 used to have a "New Login" button that a user can use to login in a separate session while my screen is locked.

(I run ```
          ${pkgs.xorg.xrdb}/bin/xrdb -merge <(echo xscreensaver\*newLoginCommand: ${pkgs.lightdm}/bin/dm-tool switch-to-greeter)
``` in my `displayManager.sessionCommands` to select the greeter)

Since #119189, this button is no longer there. (It comes back when I revert 56490749add178fbcdb319eeb1081af761430f2e).

Upstream does not seem to indicate that this feature has been removed.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/125420
