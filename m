From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: plasma/wayland: pasting images does not work
Date: Thu, 13 May 2021 16:53:32 +0000
Message-ID: <122863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122863
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Taking a screenshot to the clipboard and pasting it into an application does not appear to work in plasma wayland sessions.

**To Reproduce**
Steps to reproduce the behavior:
1. Take a screenshot with spectacle (copy to clipboard, don't save to disk)
2. Try pasting into dolphin/discord/whatever
3. Nothing happens

**Expected behavior**
Application should insert the image from the clipboard to the input line/current directory/etc

**Screenshots**
would add if this worked, but then I wouldn't have to open this issue in the first place :wink: 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.19, NixOS, 21.05.git.03e6c33e523 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-21.05pre288911.65d6153aec8"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
   - unstable channel + #117102

---
GitHub: https://github.com/NixOS/nixpkgs/issues/122863
