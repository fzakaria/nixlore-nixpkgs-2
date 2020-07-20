From: "galagora" <lightningstrikeiv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] maintainers: add meutraa
Date: Mon, 20 Jul 2020 21:16:11 +0000
Message-ID: <93558.patch.fb7752a59736@nixpkgs.nixlore.dev>
In-Reply-To: <93558@nixpkgs.nixlore.dev>
References: <93558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93558/commits/fb7752a597367de64f6afa171d89e91673f9c978
X-GitHub-Login: Galagora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                     | 6 ++++++
 pkgs/applications/editors/android-studio/common.nix | 4 ++--
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ebbb8a633e45..8d79b42d3637 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5203,6 +5203,12 @@
     github = "metadark";
     githubId = 382041;
   };
+  meutraa = {
+    email = "paul+nixpkgs@lost.host";
+    name = "Paul Meredith";
+    github = "meutraa";
+    githubId = 68550871;
+  };
   mfossen = {
     email = "msfossen@gmail.com";
     github = "mfossen";
diff --git a/pkgs/applications/editors/android-studio/common.nix b/pkgs/applications/editors/android-studio/common.nix
index 3c7de8aafbbf..f1e680f60e67 100644
--- a/pkgs/applications/editors/android-studio/common.nix
+++ b/pkgs/applications/editors/android-studio/common.nix
@@ -199,9 +199,9 @@ in runCommand
       # source-code itself).
       platforms = [ "x86_64-linux" ];
       maintainers = with maintainers; rec {
-        stable = [ primeos ];
+        stable = [ meutraa ];
         beta = [ galagora ];
-        canary = [ ];
+        canary = [ meutraa ];
         dev = canary;
       }."${channel}";
     };
