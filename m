From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: plasma/wayland: ssh-add: Could not open a connection to your authentication agent.
Date: Thu, 13 May 2021 17:05:40 +0000
Message-ID: <122865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122865
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
After switching to the wayland session of plasma it seems ssh-agent is no longer working.

**To Reproduce**
Steps to reproduce the behavior:
1. Boot into wayland session
2. Try to unlock ssh keys with ssh-add

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.19, NixOS, 21.05.git.03e6c33e523 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-21.05pre288911.65d6153aec8"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
   - nixos-unstable + #117102

---
GitHub: https://github.com/NixOS/nixpkgs/issues/122865
