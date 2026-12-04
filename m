From: "Thomas Lachaux" <21559770+ThomasLachaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnomeExtensions: auto-update
Date: Fri, 04 Dec 2026 00:56:00 +0000
Message-ID: <597284.patch.9a4d80196c85@nixpkgs.nixlore.dev>
In-Reply-To: <597284@nixpkgs.nixlore.dev>
References: <597284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597284/commits/9a4d80196c85c16fb0d2c20094d2662a1fa0531e
X-GitHub-Login: ThomasLachaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

re-ran ./pkgs/desktops/gnome/extensions/update-extensions.py
removed internet-speed-meter-2 as not existing anymore:
https://extensions.gnome.org/extension/9828/internet-speed-meter/
---
 .../desktops/gnome/extensions/collisions.json |   4 -
 .../gnome/extensions/extensionRenames.nix     |   3 -
 .../desktops/gnome/extensions/extensions.json | 524 +++++++++++-------
 3 files changed, 328 insertions(+), 203 deletions(-)

[nixlore: this patch is 805706 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/collisions.json b/pkgs/desktops/gnome/extensions/collisions.json
diff --git a/pkgs/desktops/gnome/extensions/extensionRenames.nix b/pkgs/desktops/gnome/extensions/extensionRenames.nix
diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/9a4d80196c85c16fb0d2c20094d2662a1fa0531e.patch
