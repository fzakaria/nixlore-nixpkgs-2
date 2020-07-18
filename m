From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix channels do not work the first time for a new user account
Date: Sat, 18 Jul 2020 02:01:54 +0000
Message-ID: <94078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94078
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

When a user adds a Nix channel the first time, they need to log out and back in again before being able to use it.
This happens at least on NixOS 20.03.

**Steps To Reproduce**

1. create a new user on the system
2. as that user, run ``nix-channel --add something``, ``nix channel --update``
3. attempt to use the new channel (e.g. ``nix-shell <something>``)
4. channel is not found
5. log out and log back in
6. channel is now found correctly

**Expected behavior**

Channel is found in step 4 without needing to log out and back in again.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/94078
