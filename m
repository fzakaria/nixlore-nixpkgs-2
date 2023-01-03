From: "Grace Dinh" <git@contact.dinh.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eternal-terminal: mark unbroken on darwin
Date: Tue, 03 Jan 2023 02:38:14 +0000
Message-ID: <208833.patch.5e8a6a43464c@nixpkgs.nixlore.dev>
In-Reply-To: <208833@nixpkgs.nixlore.dev>
References: <208833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208833/commits/5e8a6a43464c8d876935f7620103c0779a842d27
X-GitHub-Login: gdinh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/eternal-terminal/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/networking/eternal-terminal/default.nix b/pkgs/tools/networking/eternal-terminal/default.nix
index 96315e305ad5..900d54dc745c 100644
--- a/pkgs/tools/networking/eternal-terminal/default.nix
+++ b/pkgs/tools/networking/eternal-terminal/default.nix
@@ -50,7 +50,6 @@ stdenv.mkDerivation rec {
   doCheck = true;
 
   meta = with lib; {
-    broken = stdenv.isDarwin;
     description = "Remote shell that automatically reconnects without interrupting the session";
     homepage = "https://eternalterminal.dev/";
     license = licenses.asl20;
