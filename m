From: "Popa Ioan Alexandru" <alexioanpopa11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] themechanger: 0.10.1 -> 0.10.2
Date: Tue, 19 Oct 2021 16:26:40 +0000
Message-ID: <142233.patch.3c1be7cbe8ca@nixpkgs.nixlore.dev>
In-Reply-To: <142233@nixpkgs.nixlore.dev>
References: <142233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142233/commits/3c1be7cbe8cad9c87ce2316dbd5d79f4a3e2026f
X-GitHub-Login: ALEX11BR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/themechanger/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/themechanger/default.nix b/pkgs/applications/misc/themechanger/default.nix
index 7dd52c8ccef4..d2b92fa250b3 100644
--- a/pkgs/applications/misc/themechanger/default.nix
+++ b/pkgs/applications/misc/themechanger/default.nix
@@ -15,14 +15,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "themechanger";
-  version = "0.10.1";
+  version = "0.10.2";
   format = "other";
 
   src = fetchFromGitHub {
     owner = "ALEX11BR";
     repo = "ThemeChanger";
     rev = "v${version}";
-    sha256 = "1bxxn5bmdwaxfvyh6z2rxklwnxgvv6kh5y9m8r1k7d0n4msx1x2h";
+    sha256 = "00z1npm3lpvf0wc9z2v58pc4nxxh8x9m158kxf1k0qlz536jrzqr";
   };
 
   nativeBuildInputs = [
