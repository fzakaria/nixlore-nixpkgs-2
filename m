From: "Phil Dyer" <phildyer@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.styler: fix build
Date: Tue, 12 Oct 2021 03:05:02 +0000
Message-ID: <141315.patch.de43945c75cc@nixpkgs.nixlore.dev>
In-Reply-To: <141315@nixpkgs.nixlore.dev>
References: <141315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141315/commits/de43945c75ccc2a8c8119a6567da296f430729fd
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 65082832ce39..30474480be11 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -704,6 +704,7 @@ let
   ];
 
   packagesRequiringHome = [
+    "styler"
   ];
 
   packagesToSkipCheck = [
