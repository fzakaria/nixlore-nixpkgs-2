From: "Jayesh Bhoot" <jayesh@bhoot.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] promise_jsoo: replace the legacy variable
Date: Mon, 09 May 2022 13:47:27 +0000
Message-ID: <172194.patch.1547343fc908@nixpkgs.nixlore.dev>
In-Reply-To: <172194@nixpkgs.nixlore.dev>
References: <172194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172194/commits/1547343fc908805e247d67967a95e34e551d51b0
X-GitHub-Login: bhootd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/promise_jsoo/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/promise_jsoo/default.nix b/pkgs/development/ocaml-modules/promise_jsoo/default.nix
index 36a2406e0fb1..4dccb3c4790c 100644
--- a/pkgs/development/ocaml-modules/promise_jsoo/default.nix
+++ b/pkgs/development/ocaml-modules/promise_jsoo/default.nix
@@ -3,7 +3,7 @@
 buildDunePackage rec {
   pname = "promise_jsoo";
   version = "0.3.1";
-  minimumOCamlVersion = "4.08";
+  minimalOCamlVersion = "4.08";
   duneVersion = "3";
 
   src = fetchurl {
