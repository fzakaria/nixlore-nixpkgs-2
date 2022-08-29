From: "Martin Toman" <toman.martin@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] taler-merchant: fix git source
Date: Mon, 29 Aug 2022 18:47:12 +0000
Message-ID: <188842.patch.d731a70f0ddd@nixpkgs.nixlore.dev>
In-Reply-To: <188842@nixpkgs.nixlore.dev>
References: <188842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188842/commits/d731a70f0ddd0b2afe39d39cdec42234cd59cb32
X-GitHub-Login: tinybeachthor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/taler/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/taler/default.nix b/pkgs/applications/networking/taler/default.nix
index 7119b0de4c9b..7dd8978dc216 100644
--- a/pkgs/applications/networking/taler/default.nix
+++ b/pkgs/applications/networking/taler/default.nix
@@ -77,7 +77,7 @@ in rec {
 
     src = fetchgit {
       url = "https://git.taler.net/merchant.git";
-      rev = "60dcacf25e51cc2bff359ea1fc86cdd3d9e6083";
+      rev = "960dcacf25e51cc2bff359ea1fc86cdd3d9e6083";
       sha256 = "sha256-Wn11z6YjnylZl3z2JjBlrtZ1KHfQUHLIYWo5F+mAmNo=";
     };
     postUnpack = ''
