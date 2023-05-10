From: "Jack Leightcap" <jack@leightcap.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aerc: 0.14.0 -> 0.15.1
Date: Wed, 10 May 2023 14:56:27 +0000
Message-ID: <231094.patch.9bc619bcd6f8@nixpkgs.nixlore.dev>
In-Reply-To: <231094@nixpkgs.nixlore.dev>
References: <231094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231094/commits/9bc619bcd6f859cb055c0b1f9adec6f691078916
X-GitHub-Login: jleightcap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Jack Leightcap <jack@leightcap.com>
---
 pkgs/applications/networking/mailreaders/aerc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/mailreaders/aerc/default.nix b/pkgs/applications/networking/mailreaders/aerc/default.nix
index 9ffdb1630107..6556a7322555 100644
--- a/pkgs/applications/networking/mailreaders/aerc/default.nix
+++ b/pkgs/applications/networking/mailreaders/aerc/default.nix
@@ -12,7 +12,7 @@
 
 buildGoModule rec {
   pname = "aerc";
-  version = "0.14.0";
+  version = "0.15.1";
 
   src = fetchFromSourcehut {
     owner = "~rjarry";
