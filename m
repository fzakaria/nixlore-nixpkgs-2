From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Mon, 03 Jan 2022 22:20:23 +0000
Message-ID: <153403.patch.e134663fd7fe@nixpkgs.nixlore.dev>
In-Reply-To: <153403@nixpkgs.nixlore.dev>
References: <153403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153403/commits/e134663fd7fe837de4bb33b8578cc348efa753ff
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/PageEdit/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/office/PageEdit/default.nix b/pkgs/applications/office/PageEdit/default.nix
index 5dba13e67ca8..f313bdcded62 100644
--- a/pkgs/applications/office/PageEdit/default.nix
+++ b/pkgs/applications/office/PageEdit/default.nix
@@ -1,8 +1,9 @@
 { lib, mkDerivation, fetchFromGitHub, cmake, qtsvg, qtwebengine, qttranslations }:
 
-mkDerivation rec{
+mkDerivation rec {
   pname = "PageEdit";
   version = "1.7.0";
+
   src = fetchFromGitHub {
     owner = "Sigil-Ebook";
     repo = pname;
