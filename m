From: "Sebastian Graf" <sgraf1337@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update description of case.kak.nix
Date: Mon, 02 Nov 2020 11:16:33 +0000
Message-ID: <102470.patch.5e9dab5b2de8@nixpkgs.nixlore.dev>
In-Reply-To: <102470@nixpkgs.nixlore.dev>
References: <102470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102470/commits/5e9dab5b2de86218547b98af1e0db95822230bc8
X-GitHub-Login: sgraf812
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably Copy and pasted from `kak-buffers.nix`.
---
 pkgs/applications/editors/kakoune/plugins/case.kak.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/kakoune/plugins/case.kak.nix b/pkgs/applications/editors/kakoune/plugins/case.kak.nix
index 20df2872628f..6a2ef200e6e1 100644
--- a/pkgs/applications/editors/kakoune/plugins/case.kak.nix
+++ b/pkgs/applications/editors/kakoune/plugins/case.kak.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation {
   '';
 
   meta = with stdenv.lib; {
-    description = "Ease navigation between opened buffers in Kakoune";
+    description = "Case convention conversion for Kakoune";
     homepage = "https://gitlab.com/FlyingWombat/case.kak";
     license = licenses.unlicense;
     maintainers = with maintainers; [ eraserhd ];
