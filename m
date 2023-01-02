From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pwsafe: 1.15.0 -> 1.16.0
Date: Mon, 02 Jan 2023 19:51:28 +0000
Message-ID: <208796.patch.512e28720f0f@nixpkgs.nixlore.dev>
In-Reply-To: <208796@nixpkgs.nixlore.dev>
References: <208796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208796/commits/512e28720f0fd86ef2c825df6cacae441b469a5f
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/pwsafe/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/pwsafe/default.nix b/pkgs/applications/misc/pwsafe/default.nix
index 8f8aef6c8cfd..b1ce92086c6c 100644
--- a/pkgs/applications/misc/pwsafe/default.nix
+++ b/pkgs/applications/misc/pwsafe/default.nix
@@ -6,7 +6,7 @@
 , zip
 , gettext
 , perl
-, wxGTK30
+, wxGTK32
 , libXext
 , libXi
 , libXt
@@ -24,13 +24,13 @@
 
 stdenv.mkDerivation rec {
   pname = "pwsafe";
-  version = "1.15.0"; # do NOT update to 3.x Windows releases
+  version = "1.16.0"; # do NOT update to 3.x Windows releases
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     rev = version;
-    hash = "sha256-EyyQHp2MlGgUnikClgvP7I313Bh6H3yVPXel8Z/U6gQ=";
+    hash = "sha256-5/TOg+hiy22vlPJHheE638abhS3B5Jrul0Umgwu+gi0=";
   };
 
   nativeBuildInputs = [
@@ -46,7 +46,7 @@ stdenv.mkDerivation rec {
     libXi
     libXt
     libXtst
-    wxGTK30
+    wxGTK32
     curl
     qrencode
     libuuid
