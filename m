From: "Dmitry Ivankov" <dmitry.ivankov@cognite.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/development/python-modules/tensorflow/default.nix
Date: Tue, 20 Sep 2022 14:56:48 +0000
Message-ID: <192089.patch.3538cec71c58@nixpkgs.nixlore.dev>
In-Reply-To: <192089@nixpkgs.nixlore.dev>
References: <192089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192089/commits/3538cec71c58476d17c0a73d707279e9cd4c9017
X-GitHub-Login: dmivankov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tensorflow/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
index 7d87689a3e6e..97888d4a87bc 100644
--- a/pkgs/development/python-modules/tensorflow/default.nix
+++ b/pkgs/development/python-modules/tensorflow/default.nix
@@ -375,7 +375,7 @@ let
           # FIXME: this checksum is currently wrong, since the tensorflow dependency fetch is broken on darwin
           "sha256-j2k9Q+k41nq5nP1VjjkkNjXRov1uAda4RCMDMAthjr1="
         else
-          "sha256-/oP3+S1p2njHrl/PqIq2NfYm+5cn+jOeLHTTMf64pcA=";
+          "sha256-9IZPHo0Rv9TzgkCnIkkk/b6A9FftgXo3D4KjcwrWxuk=";
     };
 
     buildAttrs = {
