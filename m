From: "Shannan Lekwati" <shannan@lekwati.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calibre: add cchardet library
Date: Sun, 28 Mar 2021 19:11:52 +0000
Message-ID: <117904.patch.78e741c65ffe@nixpkgs.nixlore.dev>
In-Reply-To: <117904@nixpkgs.nixlore.dev>
References: <117904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117904/commits/78e741c65ffe629fab8385558eb6b73d63a3b2f8
X-GitHub-Login: slekwati
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/calibre/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/calibre/default.nix b/pkgs/applications/misc/calibre/default.nix
index 5d57ff9a5b69..f7e984620413 100644
--- a/pkgs/applications/misc/calibre/default.nix
+++ b/pkgs/applications/misc/calibre/default.nix
@@ -86,6 +86,7 @@ mkDerivation rec {
     with python3Packages; [
       apsw
       beautifulsoup4
+      cchardet
       css-parser
       cssselect
       dateutil
