From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fits-cloudctl: set meta.mainProgram
Date: Tue, 21 Sep 2021 22:53:59 +0000
Message-ID: <138850.patch.55bf4e27c403@nixpkgs.nixlore.dev>
In-Reply-To: <138850@nixpkgs.nixlore.dev>
References: <138850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138850/commits/55bf4e27c4035760fbb78fb16d95382acd8a3cef
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/fits-cloudctl/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/admin/fits-cloudctl/default.nix b/pkgs/tools/admin/fits-cloudctl/default.nix
index db04190a9bf1..c96c6c0ad090 100644
--- a/pkgs/tools/admin/fits-cloudctl/default.nix
+++ b/pkgs/tools/admin/fits-cloudctl/default.nix
@@ -1,6 +1,6 @@
-{ buildGoModule
+{ lib
+, buildGoModule
 , fetchFromGitHub
-, lib
 }:
 
 buildGoModule rec {
@@ -21,5 +21,6 @@ buildGoModule rec {
     homepage = "https://github.com/fi-ts/cloudctl";
     license = licenses.mit;
     maintainers = with maintainers; [ j0xaf ];
+    mainProgram = "cloudctl";
   };
 }
