From: "Steven Kou" <skykinetic@stevenkou.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zotero: 6.0.18 -> 6.0.19
Date: Wed, 11 Jan 2023 02:43:26 +0000
Message-ID: <210142.patch.e832a068c065@nixpkgs.nixlore.dev>
In-Reply-To: <210142@nixpkgs.nixlore.dev>
References: <210142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210142/commits/e832a068c065b316ccaebd7f0dbe3e3c76159946
X-GitHub-Login: kouyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/zotero/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/office/zotero/default.nix b/pkgs/applications/office/zotero/default.nix
index c638a4b2713b..b52f2568058e 100644
--- a/pkgs/applications/office/zotero/default.nix
+++ b/pkgs/applications/office/zotero/default.nix
@@ -41,12 +41,12 @@
 
 stdenv.mkDerivation rec {
   pname = "zotero";
-  version = "6.0.18";
+  version = "6.0.19";
 
   src = fetchurl {
     url =
       "https://download.zotero.org/client/release/${version}/Zotero-${version}_linux-x86_64.tar.bz2";
-    sha256 = "sha256-MIBhvhgttqfUO42ipVNXhdKbcN/0YPtFK8Ox8KlafG0=";
+    sha256 = "sha256-Rru77rhBzD7pOT6r8RzG3Fnf26ZoWHVaKRyTFWgWdi8=";
   };
 
   nativeBuildInputs = [ wrapGAppsHook ];
