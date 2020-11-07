From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] thunderbird*-68: mark as insecure
Date: Sat, 07 Nov 2020 17:07:35 +0000
Message-ID: <103093.patch.2a27a95edd6c@nixpkgs.nixlore.dev>
In-Reply-To: <103093@nixpkgs.nixlore.dev>
References: <103093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103093/commits/2a27a95edd6c0126f539960a2b32ee9c830869d9
X-GitHub-Login: poelzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 230728216ab79a7579b6549a91380aa9a1a3a0a0)
---
 pkgs/applications/networking/mailreaders/thunderbird-bin/68.nix | 1 +
 pkgs/applications/networking/mailreaders/thunderbird/68.nix     | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/mailreaders/thunderbird-bin/68.nix b/pkgs/applications/networking/mailreaders/thunderbird-bin/68.nix
index 8bb36d7a6900..c2e4db05f974 100644
--- a/pkgs/applications/networking/mailreaders/thunderbird-bin/68.nix
+++ b/pkgs/applications/networking/mailreaders/thunderbird-bin/68.nix
@@ -187,5 +187,6 @@ stdenv.mkDerivation {
     };
     maintainers = with stdenv.lib.maintainers; [ ];
     platforms = platforms.linux;
+    knownVulnerabilities = [ "Support ended around Semptember 2020." ];
   };
 }
diff --git a/pkgs/applications/networking/mailreaders/thunderbird/68.nix b/pkgs/applications/networking/mailreaders/thunderbird/68.nix
index 7b015d3af1a1..c90af21a6722 100644
--- a/pkgs/applications/networking/mailreaders/thunderbird/68.nix
+++ b/pkgs/applications/networking/mailreaders/thunderbird/68.nix
@@ -337,5 +337,6 @@ stdenv.mkDerivation rec {
       pierron
     ];
     platforms = platforms.linux;
+    knownVulnerabilities = [ "Support ended around Semptember 2020." ];
   };
 }
