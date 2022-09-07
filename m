From: "Victor Mignot" <victor.mignot@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Add personnal info to maintainers list
Date: Wed, 07 Sep 2022 01:33:20 +0000
Message-ID: <190087.patch.319a0fc6b4d3@nixpkgs.nixlore.dev>
In-Reply-To: <190087@nixpkgs.nixlore.dev>
References: <190087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190087/commits/319a0fc6b4d3a78e1cb2b53997b974038bdbae9b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3efd6efcefaa..025c8f5673f0 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -13771,6 +13771,15 @@
     githubId = 245573;
     name = "Dmitry Kalinkin";
   };
+  victormignot = {
+    email = "victor.mignot@protonmail.com";
+    github = "victormignot";
+    githubId = 58660971;
+    name = "Victor Mignot";
+    keys = [{
+      fingerprint = "CA5D F91A D672 683A 1F65  BBC9 0317 096D 20E0 067B";
+    }];
+  };
   vidbina = {
     email = "vid@bina.me";
     github = "vidbina";
