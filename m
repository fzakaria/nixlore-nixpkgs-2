From: "Alexander Vieth" <aovieth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] prism-ectool: license is gpl3Plus
Date: Fri, 20 Aug 2021 20:52:39 +0000
Message-ID: <134999.patch.6d6c87670b06@nixpkgs.nixlore.dev>
In-Reply-To: <134999@nixpkgs.nixlore.dev>
References: <134999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134999/commits/6d6c87670b06db41915d17719b0d8566098be006
X-GitHub-Login: avieth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Section 14 of the license at the source repository says

Each version is given a distinguishing version number.  If the
Program specifies that a certain numbered version of the GNU General
Public License "or any later version" applies to it, you have the
option of following the terms and conditions either of that numbered
version or of any later version published by the Free Software
Foundation.  If the Program does not specify a version number of the
GNU General Public License, you may choose any version ever published
by the Free Software Foundation.
---
 pkgs/os-specific/linux/purism/ectool/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/purism/ectool/default.nix b/pkgs/os-specific/linux/purism/ectool/default.nix
index c4070abcb529..8f14b2b6f0f8 100644
--- a/pkgs/os-specific/linux/purism/ectool/default.nix
+++ b/pkgs/os-specific/linux/purism/ectool/default.nix
@@ -24,7 +24,7 @@ rustPlatform.buildRustPackage rec {
   meta = with lib; {
     description = "The Purism EC tool";
     homepage = "https://source.puri.sm/firmware/librem-ec";
-    license = licenses.gpl3;
+    license = licenses.gpl3Plus;
     maintainers = [maintainers.avieth];
   };
 }
