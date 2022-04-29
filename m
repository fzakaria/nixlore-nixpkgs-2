From: "Jelle Besseling" <jelle@pingiun.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/servers/mail/cyrus/default.nix
Date: Fri, 29 Apr 2022 15:39:39 +0000
Message-ID: <170919.patch.978daf89ebf9@nixpkgs.nixlore.dev>
In-Reply-To: <170919@nixpkgs.nixlore.dev>
References: <170919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170919/commits/978daf89ebf9160efea5358146bb75286cf08d66
X-GitHub-Login: pingiun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Nikolay Korotkiy <sikmir@disroot.org>
---
 pkgs/servers/mail/cyrus/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/mail/cyrus/default.nix b/pkgs/servers/mail/cyrus/default.nix
index 20f51693c3f3..bd71a83c68f2 100644
--- a/pkgs/servers/mail/cyrus/default.nix
+++ b/pkgs/servers/mail/cyrus/default.nix
@@ -68,7 +68,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     homepage = "https://www.cyrusimap.org";
-    description = "Cyrus IMAP is an email, contacts and calendar server.";
+    description = "Cyrus IMAP is an email, contacts and calendar server";
     license = with licenses; [ bsdOriginal ];
     maintainers = with maintainers; [ pingiun ];
     platforms = platforms.unix;
