From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] antimicroX: 3.0 -> 3.0.1
Date: Mon, 31 Aug 2020 17:32:01 +0000
Message-ID: <96853.patch.be8ec16bb157@nixpkgs.nixlore.dev>
In-Reply-To: <96853@nixpkgs.nixlore.dev>
References: <96853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96853/commits/be8ec16bb15728c30989005bd2f422a314a9754e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/antimicroX/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/antimicroX/default.nix b/pkgs/tools/misc/antimicroX/default.nix
index 23418ced829e..cb5496d450c4 100644
--- a/pkgs/tools/misc/antimicroX/default.nix
+++ b/pkgs/tools/misc/antimicroX/default.nix
@@ -14,13 +14,13 @@
 
 mkDerivation rec {
   pname = "antimicroX";
-  version = "3.0";
+  version = "3.0.1";
 
   src = fetchFromGitHub {
     owner = "juliagoda";
     repo = "antimicroX";
     rev = version;
-    sha256 = "0li22sjl95233azxhyda36idnfzbb4b02wf57hnpnba6qvrlpwwl";
+    sha256 = "05asxlkgb4cgvpcyksw1cx8cz8nzi8hmw8b91lw92892j7a2r7wj";
   };
 
   nativeBuildInputs = [ cmake extra-cmake-modules pkgconfig itstool ];
