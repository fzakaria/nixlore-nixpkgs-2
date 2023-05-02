From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/24] stanc: use Dune 3
Date: Tue, 02 May 2023 14:28:50 +0000
Message-ID: <229481.patch.37bcc5d9c292@nixpkgs.nixlore.dev>
In-Reply-To: <229481@nixpkgs.nixlore.dev>
References: <229481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229481/commits/37bcc5d9c292f43f65e334d514494cd72d178e02
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/stanc/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/stanc/default.nix b/pkgs/development/compilers/stanc/default.nix
index 3b35e3d214c1..83ffc7773b02 100644
--- a/pkgs/development/compilers/stanc/default.nix
+++ b/pkgs/development/compilers/stanc/default.nix
@@ -8,6 +8,7 @@ ocamlPackages.buildDunePackage rec {
   version = "2.32.0";
 
   minimalOCamlVersion = "4.12";
+  duneVersion = "3";
 
   src = fetchFromGitHub {
     owner = "stan-dev";
