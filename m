From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/data/fonts/courier-prime/default.nix
Date: Sun, 11 Apr 2021 21:55:05 +0000
Message-ID: <119190.patch.b051e957705a@nixpkgs.nixlore.dev>
In-Reply-To: <119190@nixpkgs.nixlore.dev>
References: <119190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119190/commits/b051e957705a1b1619dbad7a8b06f87e814d20e7
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/courier-prime/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/data/fonts/courier-prime/default.nix b/pkgs/data/fonts/courier-prime/default.nix
index 8deaa92628e2..dd3e74d664db 100644
--- a/pkgs/data/fonts/courier-prime/default.nix
+++ b/pkgs/data/fonts/courier-prime/default.nix
@@ -6,8 +6,7 @@ let
   rev = "7f6d46a766acd9391d899090de467c53fd9c9cb0";
 in fetchzip rec {
   name = "courier-prime";
-  url =
-    "https://github.com/quoteunquoteapps/${repo}/archive/${rev}/${name}.zip";
+  url = "https://github.com/quoteunquoteapps/${repo}/archive/${rev}/${name}.zip";
   sha256 = "1xh4pkksm6zrafhb69q4lq093q6pl245zi9qhqw3x6c1ab718704";
 
   postFetch = ''
