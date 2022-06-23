From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome.aisleriot: update source sha256
Date: Thu, 23 Jun 2022 01:57:48 +0000
Message-ID: <178663.patch.4e82d3dc0702@nixpkgs.nixlore.dev>
In-Reply-To: <178663@nixpkgs.nixlore.dev>
References: <178663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178663/commits/4e82d3dc0702d27ef1ce04c81046b2bdcf7eaf94
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream re-tagged 3.22.23 and 3.22.24:

- https://gitlab.gnome.org/GNOME/aisleriot/-/issues/937

A direct comparison:

- 3.22.23: https://github.com/GNOME/aisleriot/compare/730f7feb480e1b69cce0a7b333c998db6cf9b4c5..9c89b6866289e21d10e2cfe29ae958f25a5c0183
- 3.22.24: https://github.com/GNOME/aisleriot/compare/21a6d3c8e60d05bc11b77e912db12966661bdc6b..b9cd13873bf8d203623d5a5f9f808c0f78c6df78

The following commits are no longer presented on 3.22.24:

- https://gitlab.gnome.org/GNOME/aisleriot/-/compare/9c89b6866289e21d10e2cfe29ae958f25a5c0183...c18c1797d43353f5419448247b5a1a1177dabdce
- https://gitlab.gnome.org/GNOME/aisleriot/-/compare/e4e55fd282a23f2093996cc5d906e85b190900e2...730f7feb480e1b69cce0a7b333c998db6cf9b4c5
- https://gitlab.gnome.org/GNOME/aisleriot/-/compare/7ed4c8c9a371e2737f857f982acba1e8bf0bd354...21a6d3c8e60d05bc11b77e912db12966661bdc6b

The following commits are no longer part of 3.22.23 but still part of 3.22.24:

- https://gitlab.gnome.org/GNOME/aisleriot/-/compare/301fa2700dec22e725db41f4c91094265703be2a...78c53b7aeaf5ed7d2dfd9d44510a5acfac2cbabf

(cherry picked from commit 2573b8bcc587eedc196d017bbf1d31acb66ee298)
---
 pkgs/desktops/gnome/games/aisleriot/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/gnome/games/aisleriot/default.nix b/pkgs/desktops/gnome/games/aisleriot/default.nix
index efbb9451d7c2..d06761e66c5e 100644
--- a/pkgs/desktops/gnome/games/aisleriot/default.nix
+++ b/pkgs/desktops/gnome/games/aisleriot/default.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
     owner = "GNOME";
     repo = pname;
     rev = version;
-    sha256 = "sha256-3pZYmYCqPULFP5Vi4anY4bnx6QMPstAOKgM1a5Kw/cc=";
+    sha256 = "sha256-G3JSqrHc2ca32RZOO6gFY8iVlEFX+kukZDcTb8O5UHk=";
   };
 
   nativeBuildInputs = [
