From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] mupdf: Add desktop item categories and keywords
Date: Mon, 21 Mar 2022 14:32:52 +0000
Message-ID: <165117.patch.8b1957c5c5da@nixpkgs.nixlore.dev>
In-Reply-To: <165117@nixpkgs.nixlore.dev>
References: <165117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165117/commits/8b1957c5c5da0b1d837d0eefb8514d5b3d6373ef
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/mupdf/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/misc/mupdf/default.nix b/pkgs/applications/misc/mupdf/default.nix
index de4ced3d75f6..9f58ef6a381c 100644
--- a/pkgs/applications/misc/mupdf/default.nix
+++ b/pkgs/applications/misc/mupdf/default.nix
@@ -94,6 +94,10 @@ stdenv.mkDerivation rec {
                                     "application/x-cbz"
                                     "application/x-pdf"
                                   ];
+                      categories = [ "Graphics" "Viewer" ];
+                      keywords = [ "mupdf" "comic" "document" "ebook" "viewer"
+                                   "cbz" "epub" "fb2" "pdf" "xps"
+                                 ];
                     })
                  ];
 
