From: "gilice" <104317939+gilice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fluffychat: fix broken vendor hash
Date: Thu, 19 Jan 2023 09:23:23 +0000
Message-ID: <211544.patch.491f6883cd71@nixpkgs.nixlore.dev>
In-Reply-To: <211544@nixpkgs.nixlore.dev>
References: <211544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211544/commits/491f6883cd71c2c5bb50c8f292d51afdd9617a9f
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fluffychat was broken since August.
---
 .../networking/instant-messengers/fluffychat/default.nix        | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/fluffychat/default.nix b/pkgs/applications/networking/instant-messengers/fluffychat/default.nix
index 22bbeb212f0e..f29b0042d046 100644
--- a/pkgs/applications/networking/instant-messengers/fluffychat/default.nix
+++ b/pkgs/applications/networking/instant-messengers/fluffychat/default.nix
@@ -10,7 +10,7 @@ flutter2.mkFlutterApp rec {
   pname = "fluffychat";
   version = "1.2.0";
 
-  vendorHash = "sha256-1PDX023WXRmRe/b1L+6Du91BvGwYNp3YATqYSQdPrRY=";
+  vendorHash = "sha256-H2FN3o1IbZFEliqOWBb2t1xo/qF7IOyTBtAdtQJK/Yo=";
 
   src = fetchFromGitLab {
     owner = "famedly";
