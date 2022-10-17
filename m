From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gnomeExtensions: run update-extensions.py
Date: Mon, 17 Oct 2022 13:33:16 +0000
Message-ID: <196424.patch.a8506443eb9f@nixpkgs.nixlore.dev>
In-Reply-To: <196424@nixpkgs.nixlore.dev>
References: <196424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196424/commits/a8506443eb9ff24225c567611ce2a49d9d3a4210
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gnome*Extensions: handle azan-islamic-prayer-times in extensionRenames.nix

as per https://github.com/NixOS/nixpkgs/pull/196424#discussion_r997242496
---
 .../desktops/gnome/extensions/collisions.json |  4 +
 .../gnome/extensions/extensionRenames.nix     |  4 +
 .../desktops/gnome/extensions/extensions.json | 87 ++++++++++---------
 3 files changed, 55 insertions(+), 40 deletions(-)

[nixlore: this patch is 895053 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/collisions.json b/pkgs/desktops/gnome/extensions/collisions.json
diff --git a/pkgs/desktops/gnome/extensions/extensionRenames.nix b/pkgs/desktops/gnome/extensions/extensionRenames.nix
diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/a8506443eb9ff24225c567611ce2a49d9d3a4210.patch
