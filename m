From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Use systemd Out-Of-Memory Killer
Date: Sun, 21 Feb 2021 13:47:13 +0000
Message-ID: <113903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113903
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Systemd has implemented an Out-Of-Memory Killer in 247, and I would for sure love to have this and use it default.
Fedora has been taking measures to introduce this in their next release over recently using earlyoom
* https://fedoraproject.org/wiki/Changes/EnableSystemdOomd
* https://src.fedoraproject.org/rpms/systemd/commits/rawhide
* https://pagure.io/releng/issue/9913

and as you can see from their recent commits in their systemd build expressions they're actively tweaking the defaults.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/113903
