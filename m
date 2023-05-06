From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/tools/networking/rabtap/default.nix
Date: Sat, 06 May 2023 19:33:10 +0000
Message-ID: <230385.patch.aefe5e2f335b@nixpkgs.nixlore.dev>
In-Reply-To: <230385@nixpkgs.nixlore.dev>
References: <230385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230385/commits/aefe5e2f335b8e73c092bcf7a7dc67068e44f136
X-GitHub-Login: eigengrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/rabtap/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/rabtap/default.nix b/pkgs/tools/networking/rabtap/default.nix
index 9407fb3c24f2..fded1938842b 100644
--- a/pkgs/tools/networking/rabtap/default.nix
+++ b/pkgs/tools/networking/rabtap/default.nix
@@ -1,4 +1,6 @@
-{ buildGoModule, fetchFromGitHub, lib }: buildGoModule rec {
+{ buildGoModule, fetchFromGitHub, lib }:
+
+buildGoModule rec {
   pname = "rabtap";
   version = "1.38.2";
 
