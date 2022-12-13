From: "Luiz Irber" <contact+github@luizirber.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add luizirber
Date: Tue, 13 Dec 2022 05:05:30 +0000
Message-ID: <205878.patch.105c76e711cb@nixpkgs.nixlore.dev>
In-Reply-To: <205878@nixpkgs.nixlore.dev>
References: <205878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205878/commits/105c76e711cbdbf5f615ce37f702cb37228f3bc1
X-GitHub-Login: luizirber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                    | 6 ++++++
 pkgs/development/python-modules/screed/default.nix | 1 +
 2 files changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index adaf6d0661b6..1e44236ac704 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -8554,6 +8554,12 @@
     githubId = 22085373;
     name = "Luis Hebendanz";
   };
+  luizirber = {
+    email = "nixpkgs@luizirber.org";
+    github = "luizirber";
+    githubId = 6642;
+    name = "Luiz Irber";
+  };
   luizribeiro = {
     email = "nixpkgs@l9o.dev";
     matrix = "@luizribeiro:matrix.org";
diff --git a/pkgs/development/python-modules/screed/default.nix b/pkgs/development/python-modules/screed/default.nix
index b2353ad30adf..f21e09d1e581 100644
--- a/pkgs/development/python-modules/screed/default.nix
+++ b/pkgs/development/python-modules/screed/default.nix
@@ -37,6 +37,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "A simple read-only sequence database, designed for short reads";
     homepage = "https://pypi.org/project/screed/";
+    maintainers = with maintainers; [ luizirber ];
     license = licenses.bsd3;
   };
 }
