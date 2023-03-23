From: "Avinash Jois" <avinash@neuralink.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wavedrom-cli: add missing giflib dep
Date: Thu, 23 Mar 2023 05:51:00 +0000
Message-ID: <222673.patch.3c7f1ceab26a@nixpkgs.nixlore.dev>
In-Reply-To: <222673@nixpkgs.nixlore.dev>
References: <222673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222673/commits/3c7f1ceab26a27dbfeb5ecb3cf461aa091dbd82c
X-GitHub-Login: avi-jois
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/node-packages/overrides.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/node-packages/overrides.nix b/pkgs/development/node-packages/overrides.nix
index 44c3eca6597b..375d73aef9d1 100644
--- a/pkgs/development/node-packages/overrides.nix
+++ b/pkgs/development/node-packages/overrides.nix
@@ -625,6 +625,7 @@ final: prev: {
     # These dependencies are required by
     # https://github.com/Automattic/node-canvas.
     buildInputs = with pkgs; [
+      giflib
       pixman
       cairo
       pango
