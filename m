From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: timeshift (System restore tool for Linux)
Date: Tue, 02 Jun 2020 08:12:42 +0000
Message-ID: <89348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89348
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
_System restore tool for Linux_

This program takes snapshots for the root directory periodically or when told to using either `rsync` or `btrfs`, and allow the user restore them if need be. It is capable to do cross-distribution restore, or 
to work from a live CD/USB.

![Screenshot of Timeshift GUI listing the snapshots](https://raw.githubusercontent.com/teejee2008/timeshift/master/images/main_window.png)

Not sure if snapshots are important for NixOS, but it saves the day when you need to restore _another distribution_ to the previous state inside NixOS, or if you are using nix package manager on other distributions.

**Metadata**

* homepage URL: https://github.com/teejee2008/timeshift
* source URL: https://github.com/teejee2008/timeshift
* license: gpl3
* platforms: linux

---
GitHub: https://github.com/NixOS/nixpkgs/issues/89348
