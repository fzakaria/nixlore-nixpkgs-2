From: "Shengyu Zhang" <reg@silverrainz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] srain: fix homepage
Date: Tue, 20 Sep 2022 07:59:55 +0000
Message-ID: <192038.patch.cf8fcef85edd@nixpkgs.nixlore.dev>
In-Reply-To: <192038@nixpkgs.nixlore.dev>
References: <192038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192038/commits/cf8fcef85edde3c867f587b70e3478cbccaff60d
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See also https://srain.silverrainz.me/blog/migrate-domain.html

(cherry picked from commit 198dd79a4a318a4f965763879b8b9541818bc1b4)
---
 pkgs/applications/networking/irc/srain/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/irc/srain/default.nix b/pkgs/applications/networking/irc/srain/default.nix
index 302fe96f1eca..a12ecca525f1 100644
--- a/pkgs/applications/networking/irc/srain/default.nix
+++ b/pkgs/applications/networking/irc/srain/default.nix
@@ -52,7 +52,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "Modern IRC client written in GTK";
-    homepage = "https://srain.im";
+    homepage = "https://srain.silverrainz.me";
     license = licenses.gpl3Plus;
     platforms = platforms.linux;
     maintainers = with maintainers; [ rewine ];
