From: "zeri42" <68825133+zeri42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adobe-reader: mark as broken
Date: Thu, 20 May 2021 19:38:19 +0000
Message-ID: <123824.patch.455f5f0d8dc7@nixpkgs.nixlore.dev>
In-Reply-To: <123824@nixpkgs.nixlore.dev>
References: <123824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123824/commits/455f5f0d8dc762abce9d9f996bc7456524a7d8a1
X-GitHub-Login: zeri42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/adobe-reader/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/adobe-reader/default.nix b/pkgs/applications/misc/adobe-reader/default.nix
index 8f1b3f5ca88f..d97e64fa038c 100644
--- a/pkgs/applications/misc/adobe-reader/default.nix
+++ b/pkgs/applications/misc/adobe-reader/default.nix
@@ -28,6 +28,7 @@ stdenv.mkDerivation {
     description = "Adobe Reader, a viewer for PDF documents";
     homepage = "http://www.adobe.com/products/reader";
     license = lib.licenses.unfree;
+    broken = true;
     knownVulnerabilities = [
       "Numerous unresolved vulnerabilities"
       "See: https://www.cvedetails.com/product/497/Adobe-Acrobat-Reader.html?vendor_id=53"
