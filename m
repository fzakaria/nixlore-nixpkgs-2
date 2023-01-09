From: "Grace Dinh" <git@contact.dinh.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eternal-terminal: mark unbroken on darwin
Date: Mon, 09 Jan 2023 00:02:03 +0000
Message-ID: <209779.patch.94e26f1f0911@nixpkgs.nixlore.dev>
In-Reply-To: <209779@nixpkgs.nixlore.dev>
References: <209779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209779/commits/94e26f1f0911c49dfde9747b48cd191a228809d8
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5e8a6a43464c8d876935f7620103c0779a842d27)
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
