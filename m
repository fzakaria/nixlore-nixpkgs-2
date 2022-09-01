From: "urlordjames" <32751441+urlordjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] drogon: 1.7.5 -> 1.8.0
Date: Thu, 01 Sep 2022 01:20:14 +0000
Message-ID: <189207.patch.d32151d198c1@nixpkgs.nixlore.dev>
In-Reply-To: <189207@nixpkgs.nixlore.dev>
References: <189207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189207/commits/d32151d198c1ec7b1fdb5b1c7bd91bc011de1fba
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ce7f162232bd68776376c946599abd6a96ae9285)
---
 pkgs/development/libraries/drogon/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/drogon/default.nix b/pkgs/development/libraries/drogon/default.nix
index 432e7626156b..26d1692b109c 100644
--- a/pkgs/development/libraries/drogon/default.nix
+++ b/pkgs/development/libraries/drogon/default.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation rec {
   pname = "drogon";
-  version = "1.7.5";
+  version = "1.8.0";
 
   src = fetchFromGitHub {
     owner = "drogonframework";
     repo = "drogon";
     rev = "v${version}";
-    sha256 = "sha256-DrpaXUaoO35DgmX8cYb3kbXfd6PlqI6pjEKnroiRxvg=";
+    sha256 = "sha256-rpn1TaEdiD/tM8F0Uc7yjF3EFGpu3/hAS0CITraLkMU=";
     fetchSubmodules = true;
   };
 
