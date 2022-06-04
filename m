From: "Simon Schoeters" <b2282e9d-46e8-4ec4-946a-b6ad84078b1c@astil.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Point changelog to tag instead of master
Date: Sat, 04 Jun 2022 13:08:21 +0000
Message-ID: <176242.patch.60e0a52f11fa@nixpkgs.nixlore.dev>
In-Reply-To: <176242@nixpkgs.nixlore.dev>
References: <176242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176242/commits/60e0a52f11fa55c2a8fcfa47c39441b343aefc73
X-GitHub-Login: cimm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Fabian Affolter <mail@fabian-affolter.ch>
---
 pkgs/tools/bluetooth/bluewalker/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/bluetooth/bluewalker/default.nix b/pkgs/tools/bluetooth/bluewalker/default.nix
index 8063355b7059..06241b1436ae 100644
--- a/pkgs/tools/bluetooth/bluewalker/default.nix
+++ b/pkgs/tools/bluetooth/bluewalker/default.nix
@@ -21,7 +21,7 @@ buildGoModule rec {
   meta = with lib; {
     description = "Simple command line Bluetooth LE scanner";
     homepage = "https://gitlab.com/jtaimisto/bluewalker";
-    changelog = "https://gitlab.com/jtaimisto/${pname}/-/raw/master/CHANGELOG";
+    changelog = "https://gitlab.com/jtaimisto/bluewalker/-/tags/v${version}";
     license = licenses.bsd2;
     maintainers = with maintainers; [ cimm ];
     platforms = platforms.linux;
