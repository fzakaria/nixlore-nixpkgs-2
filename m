From: "Tobias Markus" <tobias@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.gdtoolkit: Add maintainer tmarkus
Date: Tue, 14 Feb 2023 16:07:14 +0000
Message-ID: <216329.patch.4d0a9e21f5bd@nixpkgs.nixlore.dev>
In-Reply-To: <216329@nixpkgs.nixlore.dev>
References: <216329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216329/commits/4d0a9e21f5bd8eb47625fdc0454058b6c8fc402e
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gdtoolkit/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/gdtoolkit/default.nix b/pkgs/development/python-modules/gdtoolkit/default.nix
index cc6c9c7ee440..2ca2f67cc9e2 100644
--- a/pkgs/development/python-modules/gdtoolkit/default.nix
+++ b/pkgs/development/python-modules/gdtoolkit/default.nix
@@ -85,6 +85,6 @@ buildPythonPackage rec {
     description = "Independent set of tools for working with Godot's GDScript - parser, linter and formatter";
     homepage = "https://github.com/Scony/godot-gdscript-toolkit";
     license = licenses.mit;
-    maintainers = with maintainers; [ shiryel ];
+    maintainers = with maintainers; [ shiryel tmarkus ];
   };
 }
