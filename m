From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Merge pull request #98051 from lb5tr/master
Date: Fri, 18 Sep 2020 22:28:11 +0000
Message-ID: <98237.patch.f2a5a2018cba@nixpkgs.nixlore.dev>
In-Reply-To: <98237@nixpkgs.nixlore.dev>
References: <98237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98237/commits/f2a5a2018cbab69e7b02d4b5176d378250e2c66a
X-GitHub-Login: lb5tr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vcv-rack: fix broken pffft reference
(cherry picked from commit 5096b51667dfa837d7253a3a5b7ac2b8ce8551a3)

Reason: only changed download ref. Source code of pffft remains unchanged.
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
