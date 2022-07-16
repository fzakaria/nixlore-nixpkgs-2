From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/audio/jack-autoconnect/default.nix
Date: Sat, 16 Jul 2022 21:01:45 +0000
Message-ID: <181763.patch.7ad9bb676bcc@nixpkgs.nixlore.dev>
In-Reply-To: <181763@nixpkgs.nixlore.dev>
References: <181763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181763/commits/7ad9bb676bccbfcbf7e6194d16271e45466efb56
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a211a787b0e241b1687fb92eb6ee413ed13cb28b)
---
 pkgs/applications/audio/jack-autoconnect/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/jack-autoconnect/default.nix b/pkgs/applications/audio/jack-autoconnect/default.nix
index b9532609ee5d..302571c2be4d 100644
--- a/pkgs/applications/audio/jack-autoconnect/default.nix
+++ b/pkgs/applications/audio/jack-autoconnect/default.nix
@@ -7,7 +7,7 @@ mkDerivation rec {
 
   src = fetchFromGitHub {
     owner = "kripton";
-    repo = "jack_autoconnect";
+    repo = pname;
     rev = "fe0c8f69149e30979e067646f80b9d326341c02b";
     sha256 = "sha256-imvNc498Q2W9RKmiOoNepSoJzIv2tGvFG6hx+seiifw=";
   };
