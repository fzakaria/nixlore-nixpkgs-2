From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buf: add patch comment
Date: Tue, 13 Jul 2021 15:07:12 +0000
Message-ID: <130102.patch.22812f4becb0@nixpkgs.nixlore.dev>
In-Reply-To: <130102@nixpkgs.nixlore.dev>
References: <130102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130102/commits/22812f4becb0306680b596c865e58fb26aea10ed
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To satisfy https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
---
 pkgs/development/tools/buf/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/buf/default.nix b/pkgs/development/tools/buf/default.nix
index c1060744f449..ac918697f15d 100644
--- a/pkgs/development/tools/buf/default.nix
+++ b/pkgs/development/tools/buf/default.nix
@@ -19,6 +19,7 @@ buildGoModule rec {
   vendorSha256 = "sha256-HT0dsGniBoQW2Y7MhahDeFvE0nCASoPdzHETju0JuRY=";
 
   patches = [
+    # Skip a test that requires networking to be available to work.
     ./skip_test_requiring_network.patch
   ];
 
