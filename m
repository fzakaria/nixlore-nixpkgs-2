From: "Eric Drechsel" <eric@pdxhub.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] river-tag-overlay: mark as broken on Aarch64, pending upstream fix
Date: Sat, 10 Dec 2022 17:33:53 +0000
Message-ID: <205513.patch.aba66717cf63@nixpkgs.nixlore.dev>
In-Reply-To: <205513@nixpkgs.nixlore.dev>
References: <205513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205513/commits/aba66717cf63375c781bdc476228cacd4f938838
X-GitHub-Login: edrex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/river-tag-overlay/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/river-tag-overlay/default.nix b/pkgs/applications/misc/river-tag-overlay/default.nix
index 79e1a00c90b6..4aa2a3c59a97 100644
--- a/pkgs/applications/misc/river-tag-overlay/default.nix
+++ b/pkgs/applications/misc/river-tag-overlay/default.nix
@@ -25,5 +25,6 @@ stdenv.mkDerivation rec {
     license = licenses.gpl3Only;
     maintainers = with maintainers; [ edrex ];
     platforms = platforms.linux;
+    broken = stdenv.isAarch64;
   };
 }
