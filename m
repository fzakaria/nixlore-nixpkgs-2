From: "Markus Schneider" <mschneider@linkdot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rpiplay: unstable-2021-02-27 -> unstable-2021-06-14
Date: Thu, 29 Apr 2021 05:15:58 +0000
Message-ID: <121117.patch.0527101bf794@nixpkgs.nixlore.dev>
In-Reply-To: <121117@nixpkgs.nixlore.dev>
References: <121117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121117/commits/0527101bf7943b1ddc9001881ee0aa4d1cc292c0
X-GitHub-Login: feijoas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/rpiplay/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/rpiplay/default.nix b/pkgs/servers/rpiplay/default.nix
index 187904d4385c..672c6746abcb 100644
--- a/pkgs/servers/rpiplay/default.nix
+++ b/pkgs/servers/rpiplay/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "rpiplay";
-  version = "unstable-2021-02-27";
+  version = "unstable-2021-06-14";
 
   src = fetchFromGitHub {
     owner = "FD-";
     repo = "RPiPlay";
-    rev = "4a65c7b84ff09acd7d6d494bb9037bbf106153a8";
-    sha256 = "06znqlj5b09z3mc965dyvmx2kh64fd7s571q34fh8r9ng98k351s";
+    rev = "35dd995fceed29183cbfad0d4110ae48e0635786";
+    sha256 = "sha256-qe7ZTT45NYvzgnhRmz15uGT/FnGi9uppbKVbmch5B9A=";
   };
 
   patches = [
