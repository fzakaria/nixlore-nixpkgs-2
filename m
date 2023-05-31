From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] apx: add changelog to meta
Date: Wed, 31 May 2023 04:38:18 +0000
Message-ID: <235126.patch.01f12a564fb4@nixpkgs.nixlore.dev>
In-Reply-To: <235126@nixpkgs.nixlore.dev>
References: <235126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235126/commits/01f12a564fb4923134d5142a73fa3eebac1d6fcc
X-GitHub-Login: MGlolenstine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/apx/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/apx/default.nix b/pkgs/tools/package-management/apx/default.nix
index 61e24cf8f60a..a5f76e692dc3 100644
--- a/pkgs/tools/package-management/apx/default.nix
+++ b/pkgs/tools/package-management/apx/default.nix
@@ -14,7 +14,7 @@ buildGoModule rec {
   src = fetchFromGitHub {
     owner = "Vanilla-OS";
     repo = pname;
-    rev = version;
+    rev = "refs/tags/${version}";
     hash = "sha256-nBhSl4r7LlgCA5/HCLpOleihE5n/JCJgf43KdCklQbg=";
   };
 
@@ -47,6 +47,7 @@ buildGoModule rec {
   meta = with lib; {
     description = "The Vanilla OS package manager";
     homepage = "https://github.com/Vanilla-OS/apx";
+    changelog = "https://github.com/Vanilla-OS/apx/releases/tag/${version}";
     license = licenses.gpl3;
     maintainers = with maintainers; [ dit7ya ];
   };
