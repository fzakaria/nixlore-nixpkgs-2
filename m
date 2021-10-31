From: "rewine" <lhongxu@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] logseq: 0.4.2 -> 0.4.5
Date: Sun, 31 Oct 2021 17:46:53 +0000
Message-ID: <144017.patch.dcc6f3485f1e@nixpkgs.nixlore.dev>
In-Reply-To: <144017@nixpkgs.nixlore.dev>
References: <144017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144017/commits/dcc6f3485f1eaae305ec53957412b088996892fe
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/logseq/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/logseq/default.nix b/pkgs/applications/misc/logseq/default.nix
index 7e34ec0a36d9..bb296cff583e 100644
--- a/pkgs/applications/misc/logseq/default.nix
+++ b/pkgs/applications/misc/logseq/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "logseq";
-  version = "0.4.2";
+  version = "0.4.5";
 
   src = fetchurl {
     url = "https://github.com/logseq/logseq/releases/download/${version}/logseq-linux-x64-${version}.AppImage";
-    sha256 = "BEDScQtGfkp74Gx3RKK8ItNQ9JD8AJkl1zdS/gZqyXk=";
+    sha256 = "1n3pwix2a6yb8qxgly713pamhcpbdg8jky7y12g4ayg1gmj9pk0h";
     name = "${pname}-${version}.AppImage";
   };
 
