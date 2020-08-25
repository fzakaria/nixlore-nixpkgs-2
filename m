From: "ImExtends" <sharosari@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] adding extends to maintainer list
Date: Tue, 25 Aug 2020 08:36:37 +0000
Message-ID: <96253.patch.62f394c31ce1@nixpkgs.nixlore.dev>
In-Reply-To: <96253@nixpkgs.nixlore.dev>
References: <96253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96253/commits/62f394c31ce111afd1556f1f28e8d4b4c25bb311
X-GitHub-Login: ImExtends
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index fe06e428ff05..45cc79aa0531 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2717,6 +2717,12 @@
     githubId = 857308;
     name = "Joe Hermaszewski";
   };
+  extends = {
+    email = "sharosari@gmail.com";
+    github = "ImExtends";
+    githubId = 55919390;
+    name = "Vincent VILLIAUMEY";
+  };
   eyjhb = {
     email = "eyjhbb@gmail.com";
     github = "eyJhb";
