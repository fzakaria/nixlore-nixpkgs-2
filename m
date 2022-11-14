From: "archer-65" <mario.liguori.056@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] added author to maintainers list
Date: Mon, 14 Nov 2022 16:43:26 +0000
Message-ID: <201203.patch.5f0638eadad6@nixpkgs.nixlore.dev>
In-Reply-To: <201203@nixpkgs.nixlore.dev>
References: <201203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201203/commits/5f0638eadad674bd436423b90af5d6ac02933523
X-GitHub-Login: archer-65
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/mailreaders/notmuch/notmuch-mailmover.nix        | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/mailreaders/notmuch/notmuch-mailmover.nix b/pkgs/applications/networking/mailreaders/notmuch/notmuch-mailmover.nix
index 04af1a4ae6d7..b51f57e77c87 100644
--- a/pkgs/applications/networking/mailreaders/notmuch/notmuch-mailmover.nix
+++ b/pkgs/applications/networking/mailreaders/notmuch/notmuch-mailmover.nix
@@ -24,7 +24,7 @@ rustPlatform.buildRustPackage rec {
     description = "Application to assign notmuch tagged mails to IMAP folders";
     homepage = "https://github.com/michaeladler/notmuch-mailmover/";
     license = licenses.asl20;
-    maintainers = with maintainers; [archer-65];
+    maintainers = with maintainers; [michaeladler archer-65];
     platforms = platforms.all;
   };
 }
