From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/development/python-modules/biliass/default.nix
Date: Tue, 20 Dec 2022 10:35:46 +0000
Message-ID: <206987.patch.5fbb537c99e2@nixpkgs.nixlore.dev>
In-Reply-To: <206987@nixpkgs.nixlore.dev>
References: <206987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206987/commits/5fbb537c99e2ff463566c5c147ca4e66fc7254b7
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/biliass/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/biliass/default.nix b/pkgs/development/python-modules/biliass/default.nix
index bd7d1ccf425d..7fe88b306373 100644
--- a/pkgs/development/python-modules/biliass/default.nix
+++ b/pkgs/development/python-modules/biliass/default.nix
@@ -16,6 +16,7 @@ buildPythonPackage rec {
   };
 
   postPatch = ''
+    # relax protobuf version constraint
     sed -i -e 's/4.21.9/4.21.8/' setup.py
   '';
 
