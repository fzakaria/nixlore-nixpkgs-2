From: "Noah Fontes" <noah@noahfontes.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] maintainers: add impl
Date: Fri, 02 Sep 2022 16:36:49 +0000
Message-ID: <189487.patch.9b067c31fc4a@nixpkgs.nixlore.dev>
In-Reply-To: <189487@nixpkgs.nixlore.dev>
References: <189487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189487/commits/9b067c31fc4a5b9a3a26448bfc98eaa594dba99d
X-GitHub-Login: impl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3efd6efcefaa..2a4db2937cac 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5625,6 +5625,16 @@
     githubId = 510202;
     name = "Ismaël Bouya";
   };
+  impl = {
+    email = "noah@noahfontes.com";
+    matrix = "@impl:matrix.org";
+    github = "impl";
+    githubId = 41129;
+    name = "Noah Fontes";
+    keys = [{
+      fingerprint = "F5B2 BE1B 9AAD 98FE 2916  5597 3665 FFF7 9D38 7BAA";
+    }];
+  };
   imsofi = {
     email = "sofi+git@mailbox.org";
     github = "imsofi";
