From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .github/labeler.yml: add vscode label
Date: Thu, 22 Sep 2022 00:00:07 +0000
Message-ID: <192336.patch.9c8c7f4dd9b4@nixpkgs.nixlore.dev>
In-Reply-To: <192336@nixpkgs.nixlore.dev>
References: <192336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192336/commits/9c8c7f4dd9b4efb0ae0c00df3c7770154bc47d7b
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/labeler.yml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/.github/labeler.yml b/.github/labeler.yml
index 47ec892e2266..412dff9c06f8 100644
--- a/.github/labeler.yml
+++ b/.github/labeler.yml
@@ -143,6 +143,9 @@
   - nixos/modules/programs/neovim.nix
   - pkgs/applications/editors/neovim/**/*
 
+"6.topic: vscode":
+  - pkgs/applications/editors/vscode/**/*
+
 "6.topic: xfce":
   - nixos/doc/manual/configuration/xfce.xml
   - nixos/modules/services/x11/desktop-managers/xfce.nix
