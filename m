From: "Simon Schoeters" <b2282e9d-46e8-4ec4-946a-b6ad84078b1c@astil.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Add homepage URL instead of variable
Date: Sat, 04 Jun 2022 13:08:20 +0000
Message-ID: <176242.patch.0fd254313ef8@nixpkgs.nixlore.dev>
In-Reply-To: <176242@nixpkgs.nixlore.dev>
References: <176242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176242/commits/0fd254313ef88ee7f73040211639a01ab32b3fae
X-GitHub-Login: cimm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Fabian Affolter <mail@fabian-affolter.ch>
---
 pkgs/tools/bluetooth/bluewalker/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/bluetooth/bluewalker/default.nix b/pkgs/tools/bluetooth/bluewalker/default.nix
index 8aa113f04513..8063355b7059 100644
--- a/pkgs/tools/bluetooth/bluewalker/default.nix
+++ b/pkgs/tools/bluetooth/bluewalker/default.nix
@@ -20,7 +20,7 @@ buildGoModule rec {
 
   meta = with lib; {
     description = "Simple command line Bluetooth LE scanner";
-    homepage = src.meta.homepage;
+    homepage = "https://gitlab.com/jtaimisto/bluewalker";
     changelog = "https://gitlab.com/jtaimisto/${pname}/-/raw/master/CHANGELOG";
     license = licenses.bsd2;
     maintainers = with maintainers; [ cimm ];
