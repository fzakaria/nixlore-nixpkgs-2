From: "x61s" <x61s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Baloo on plasma5 indexes /nix and exclude list is not preserved
Date: Tue, 29 Sep 2020 09:24:07 +0000
Message-ID: <99120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99120
X-GitHub-Login: x61s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Default KDE installation has Search indexer enabled by default. Every time I rebuild my installation, Baloo (indexer) trying to index the /nix directory. Every time I add /nix to exclude list in File Search - System Settings, the next reboot completely wipes this exclude list.

The problem: it works even on Battery power and takes 12-35% CPU load on T580.

Indexer may be useful, but /nix directory must be excluded by default and this settings must be permanent for KDE.

![Screenshot_20200929_152551](https://user-images.githubusercontent.com/198153/94540348-2d03a500-0268-11eb-962d-f71104a9d64e.png)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/99120
