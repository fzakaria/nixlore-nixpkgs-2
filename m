From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/41] switch tar from git to tarball download
Date: Mon, 20 Jun 2022 12:25:51 +0000
Message-ID: <178320.patch.63c52f4035d8@nixpkgs.nixlore.dev>
In-Reply-To: <178320@nixpkgs.nixlore.dev>
References: <178320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178320/commits/63c52f4035d8760bcaf3c6716f105a25b31fe62d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/koreader/vendored.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/koreader/vendored.nix b/pkgs/applications/misc/koreader/vendored.nix
index b478b0c3b474..e0dc1731ec6d 100644
--- a/pkgs/applications/misc/koreader/vendored.nix
+++ b/pkgs/applications/misc/koreader/vendored.nix
@@ -194,9 +194,9 @@
     hash = "sha256-mJ9LrQ/l0SRmueg+IfGnS0NcNheGdOZ2Gl7KMFiK6is=";
   };
   tar = {
-    url = "https://git.savannah.gnu.org/git/tar.git";
-    tag = "release_1_32";
-    hash = "sha256-IidDRRTj3QgXXRTKnfz4bhfxGJEhm3q+D5PzV2QCYdM=";
+    url = "http://ftpmirror.gnu.org/tar/tar-1.34.tar.gz";
+    hash = "sha256-A9kIz1doz+a3rViMkhxu0hrKv7K3m3iNEzBFNQdkeu0=";
+    filename = "tar-1.34.tar.gz";
   };
   tesseract = {
     url = "https://github.com/tesseract-ocr/tesseract.git";
