From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add NixOS desktop VM tests for "nixos-rebuild switch"
Date: Sat, 20 Nov 2021 21:47:58 +0000
Message-ID: <146809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146809
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At this point it's just an idea but for quite a while I wanted to check if we could add a VM test that is based on a channel (nixos-unstable and ideally more) and runs a WM/DE (e.g. Sway) and checks if that WM/DE is still running fine after a `nixos-rebuild switch` to the current `master` revision. Any help is of course welcome (I lacked time so far).

Background: We occasionally merge problematic NixOS changes that cause issues (e.g. crashing important system services) when rebuilding the system and switching to that new generation.

E.g. (WIP):
- https://github.com/NixOS/nixpkgs/issues/146727

---
GitHub: https://github.com/NixOS/nixpkgs/issues/146809
