From: "milahu" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] slugid: set maintainers
Date: Tue, 12 Oct 2021 20:34:17 +0000
Message-ID: <141409.patch.b481def4ade9@nixpkgs.nixlore.dev>
In-Reply-To: <141409@nixpkgs.nixlore.dev>
References: <141409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141409/commits/b481def4ade94653e299678a8bf969694e6d70ff
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/slugid/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/slugid/default.nix b/pkgs/development/python-modules/slugid/default.nix
index 15c9756c3ec1..f04151031fab 100644
--- a/pkgs/development/python-modules/slugid/default.nix
+++ b/pkgs/development/python-modules/slugid/default.nix
@@ -20,6 +20,6 @@ buildPythonPackage rec {
     description = "Compress UUIDs. a URL-safe base64 UUID encoder for generating 22 character slugs";
     homepage = "https://github.com/taskcluster/slugid.py";
     license = licenses.mpl20;
-    #maintainers = [];
+    maintainers = with maintainers; [ milahu ];
   };
 } 
