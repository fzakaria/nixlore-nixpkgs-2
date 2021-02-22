From: "Imran Hossain" <hi@imranh.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] zotero: Add i077 as maintainer
Date: Mon, 22 Feb 2021 00:40:36 +0000
Message-ID: <113964.patch.8b905d027ae9@nixpkgs.nixlore.dev>
In-Reply-To: <113964@nixpkgs.nixlore.dev>
References: <113964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113964/commits/8b905d027ae99958506387ea8b1e62a267f04b5d
X-GitHub-Login: i077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/zotero/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/office/zotero/default.nix b/pkgs/applications/office/zotero/default.nix
index 0ced248fa43f..c318f91727a4 100644
--- a/pkgs/applications/office/zotero/default.nix
+++ b/pkgs/applications/office/zotero/default.nix
@@ -143,5 +143,6 @@ stdenv.mkDerivation rec {
     description = "Collect, organize, cite, and share your research sources";
     license = licenses.agpl3;
     platforms = platforms.linux;
+    maintainers = with maintainers; [ i077 ];
   };
 }
