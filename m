From: "aviallon" <aviallon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: sddm-unstable
Date: Thu, 25 May 2023 10:10:37 +0000
Message-ID: <233965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233965
X-GitHub-Login: aviallon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

SDDM has not been updated in more than 3 years.
Wayland or even even non-root X11 hasn't landed in any release yet.

This causes issues with some setups, and I currently have to maintain my own SDDM-unstable package.

I thus suggest that a new, `sddm-unstable` package be created, following the project's master or even develop branch.

A new module option could then be created at `services.xserver.displayManager.sddm.package` to use the unstable package instead of the default one if the user so-chooses.

**Metadata**

* homepage URL: https://github.com/sddm/sddm
* source URL: https://github.com/sddm/sddm
* license: gpl2
* platforms: unix, linux

---
GitHub: https://github.com/NixOS/nixpkgs/issues/233965
