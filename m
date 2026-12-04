From: "Thomas Lachaux" <21559770+ThomasLachaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions: auto-update
Date: Fri, 04 Dec 2026 00:55:59 +0000
Message-ID: <597284.patch.f9b1f4149dae@nixpkgs.nixlore.dev>
In-Reply-To: <597284@nixpkgs.nixlore.dev>
References: <597284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597284/commits/f9b1f4149dae7447f054303b5611e8d3de9ce88f
X-GitHub-Login: ThomasLachaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204005559.z761ZGCeWqnm5Gw3wo-lnM5KmBI3F3oVAHARX49cBU4@z>

- Ran ./pkgs/desktops/gnome/extensions/update-extensions.py
- Fixed bluetooth-battery name conflict. bluetooth-battery@gra4ev is the
  new extension, so suffixed with '-2'
- Removed internet-speed-meter-2 as not existing anymore:
  https://extensions.gnome.org/extension/9828/internet-speed-meter/
---
 .../desktops/gnome/extensions/collisions.json |    8 +-
 .../gnome/extensions/extensionRenames.nix     |    6 +-
 .../desktops/gnome/extensions/extensions.json | 1206 ++++++++++-------
 3 files changed, 756 insertions(+), 464 deletions(-)

[nixlore: this patch is 1738906 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/collisions.json b/pkgs/desktops/gnome/extensions/collisions.json
diff --git a/pkgs/desktops/gnome/extensions/extensionRenames.nix b/pkgs/desktops/gnome/extensions/extensionRenames.nix
diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/f9b1f4149dae7447f054303b5611e8d3de9ce88f.patch
