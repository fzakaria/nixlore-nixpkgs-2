From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/25] kicad: rename wxPython_4_1 to wxPython
Date: Fri, 15 Oct 2021 19:20:46 +0000
Message-ID: <141794.patch.19293c976eb1@nixpkgs.nixlore.dev>
In-Reply-To: <141794@nixpkgs.nixlore.dev>
References: <141794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141794/commits/19293c976eb1f8c27e0fa0349ec909bf735b72b1
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/electronics/kicad/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/electronics/kicad/default.nix b/pkgs/applications/science/electronics/kicad/default.nix
index 9d7b1b7e5636..d855dde0cd04 100644
--- a/pkgs/applications/science/electronics/kicad/default.nix
+++ b/pkgs/applications/science/electronics/kicad/default.nix
@@ -150,7 +150,7 @@ let
   python = python3;
   wxPython = if (stable)
     then python.pkgs.wxPython_4_0
-    else python.pkgs.wxPython_4_1;
+    else python.pkgs.wxPython;
 
   inherit (lib) concatStringsSep flatten optionalString optionals;
 in
