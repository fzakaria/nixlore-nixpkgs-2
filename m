From: "lb5tr" <jakub@kubiak.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vcv-rack: fix broken pfft reference
Date: Tue, 15 Sep 2020 16:22:13 +0000
Message-ID: <98051.patch.e469ddc97940@nixpkgs.nixlore.dev>
In-Reply-To: <98051@nixpkgs.nixlore.dev>
References: <98051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98051/commits/e469ddc9794075e4f00135e731d89c6096cf9e4d
X-GitHub-Login: lb5tr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/vcv-rack/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/vcv-rack/default.nix b/pkgs/applications/audio/vcv-rack/default.nix
index 2aa09ec0be81..18d8f7415b56 100644
--- a/pkgs/applications/audio/vcv-rack/default.nix
+++ b/pkgs/applications/audio/vcv-rack/default.nix
@@ -10,7 +10,7 @@ let
   pfft-source = fetchFromBitbucket {
     owner = "jpommier";
     repo = "pffft";
-    rev = "29e4f76ac53bef048938754f32231d7836401f79";
+    rev = "74d7261be17cf659d5930d4830609406bd7553e3";
     sha256 = "084csgqa6f1a270bhybjayrh3mpyi2jimc87qkdgsqcp8ycsx1l1";
   };
   nanovg-source = fetchFromGitHub {
