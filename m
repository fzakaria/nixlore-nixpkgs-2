From: "Vonfry" <mail@vonfry.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fcitx-engines.rime: mark as broken
Date: Thu, 26 Jan 2023 02:38:10 +0000
Message-ID: <212696.patch.7a63ba87b551@nixpkgs.nixlore.dev>
In-Reply-To: <212696@nixpkgs.nixlore.dev>
References: <212696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212696/commits/7a63ba87b551df39f238e8494fcea404e5f1f44b
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this package is deprecated, please use fcitx5 instead.
and it cannot be built with the new version of librime
---
 pkgs/tools/inputmethods/fcitx-engines/fcitx-rime/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/inputmethods/fcitx-engines/fcitx-rime/default.nix b/pkgs/tools/inputmethods/fcitx-engines/fcitx-rime/default.nix
index 42c02fe003d7..65363b262706 100644
--- a/pkgs/tools/inputmethods/fcitx-engines/fcitx-rime/default.nix
+++ b/pkgs/tools/inputmethods/fcitx-engines/fcitx-rime/default.nix
@@ -30,5 +30,8 @@ stdenv.mkDerivation rec {
     license       = licenses.gpl2;
     platforms     = platforms.linux;
     maintainers   = with maintainers; [ sifmelcara ];
+    # this package is deprecated, please use fcitx5 instead.
+    # and it cannot be built with the new version of librime
+    broken        = true;
   };
 }
