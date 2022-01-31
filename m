From: "Vincent Demeester" <vincent@sbr.pm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Set the correct license for gauge (asl20)
Date: Mon, 31 Jan 2022 15:49:57 +0000
Message-ID: <157532.patch.2346a6f7e7cf@nixpkgs.nixlore.dev>
In-Reply-To: <157532@nixpkgs.nixlore.dev>
References: <157532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157532/commits/2346a6f7e7cf8eb64ef36dae761ce50b1c5314b1
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Renaud <c0bw3b@users.noreply.github.com>
---
 pkgs/development/tools/gauge/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/gauge/default.nix b/pkgs/development/tools/gauge/default.nix
index 888d3ab0b817..1048ca194411 100644
--- a/pkgs/development/tools/gauge/default.nix
+++ b/pkgs/development/tools/gauge/default.nix
@@ -18,7 +18,7 @@ buildGoModule rec {
   meta = with lib; {
     description = "Light weight cross-platform test automation";
     homepage = "https://gauge.org";
-    license = licenses.gpl3;
+    license = licenses.asl20;
     maintainers = [ maintainers.vdemeester ];
     platforms = platforms.unix;
   };
