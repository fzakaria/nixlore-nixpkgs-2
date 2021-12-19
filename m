From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pkgs/pantheon: fix typo
Date: Sun, 19 Dec 2021 01:42:50 +0000
Message-ID: <151252.patch.52f2c2500a62@nixpkgs.nixlore.dev>
In-Reply-To: <151252@nixpkgs.nixlore.dev>
References: <151252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151252/commits/52f2c2500a62fdf7ea267b91307613031547a9c7
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/pantheon/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/pantheon/default.nix b/pkgs/desktops/pantheon/default.nix
index 7569b2eb4f69..f4ca6375b654 100644
--- a/pkgs/desktops/pantheon/default.nix
+++ b/pkgs/desktops/pantheon/default.nix
@@ -230,7 +230,7 @@ lib.makeScope pkgs.newScope (self: with self; {
   ### THIRD-PARTY
 
   # Put packages that ONLY works with Pantheon in pkgs/desktops/pantheon/third-party,
-  # specfically third party switchboard plugins and wingpanel indicators.
+  # specifically third party switchboard plugins and wingpanel indicators.
   # Please call these packages in pkgs/top-level/all-packages.nix instead of this file.
   # https://github.com/NixOS/nixpkgs/issues/115222#issuecomment-906868654
 
