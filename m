From: "Tungsten842" <886724vf@anonaddy.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sdrangel: add myself as mantainer
Date: Tue, 21 Mar 2023 20:47:18 +0000
Message-ID: <222419.patch.684895946026@nixpkgs.nixlore.dev>
In-Reply-To: <222419@nixpkgs.nixlore.dev>
References: <222419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222419/commits/6848959460260b8c6e4e6411b6f00af2ee09e332
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/sdrangel/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/radio/sdrangel/default.nix b/pkgs/applications/radio/sdrangel/default.nix
index e6e867f477ba..e0ae61743164 100644
--- a/pkgs/applications/radio/sdrangel/default.nix
+++ b/pkgs/applications/radio/sdrangel/default.nix
@@ -123,7 +123,7 @@ mkDerivation rec {
     '';
     homepage = "https://github.com/f4exb/sdrangel";
     license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ alkeryn ];
+    maintainers = with maintainers; [ alkeryn Tungsten842 ];
     platforms = platforms.unix;
   };
 }
