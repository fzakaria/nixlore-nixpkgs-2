From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/tools/admin/mycli/default.nix
Date: Tue, 08 Dec 2020 08:55:30 +0000
Message-ID: <106334.patch.d3a43f3c033f@nixpkgs.nixlore.dev>
In-Reply-To: <106334@nixpkgs.nixlore.dev>
References: <106334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106334/commits/d3a43f3c033fc16d01ce3d3c047013a800a570cf
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/mycli/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/admin/mycli/default.nix b/pkgs/tools/admin/mycli/default.nix
index 79168de833c2..01b82dde4d51 100644
--- a/pkgs/tools/admin/mycli/default.nix
+++ b/pkgs/tools/admin/mycli/default.nix
@@ -37,6 +37,7 @@ buildPythonApplication rec {
       excludes = [ "changelog.md" "mycli/AUTHORS" ];
     })
   ];
+
   postPatch = ''
     substituteInPlace setup.py \
       --replace "sqlparse>=0.3.0,<0.4.0" "sqlparse"
