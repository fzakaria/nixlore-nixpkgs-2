From: =?utf-8?q?Roberto_Di_Remigio_Eik=C3=A5s?= <roberto@totaltrash.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dagger: 0.2.36 -> 0.3.7
Date: Mon, 12 Dec 2022 10:27:07 +0000
Message-ID: <205756.patch.166a43f08e84@nixpkgs.nixlore.dev>
In-Reply-To: <205756@nixpkgs.nixlore.dev>
References: <205756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205756/commits/166a43f08e84ced59e32051b7954f61e346bf01d
X-GitHub-Login: robertodr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/tools/continuous-integration/dagger/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/continuous-integration/dagger/default.nix b/pkgs/development/tools/continuous-integration/dagger/default.nix
index 78c93efc2b9f..fb611e01d487 100644
--- a/pkgs/development/tools/continuous-integration/dagger/default.nix
+++ b/pkgs/development/tools/continuous-integration/dagger/default.nix
@@ -2,7 +2,7 @@
 
 buildGoModule rec {
   pname = "dagger";
-  version = "0.2.36";
+  version = "0.3.7";
 
   src = fetchFromGitHub {
     owner = "dagger";
