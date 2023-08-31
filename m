From: "Matthias Thym" <git@thym.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ipscan: add comment for alias
Date: Thu, 31 Aug 2023 12:11:40 +0000
Message-ID: <252555.patch.a5456b83462d@nixpkgs.nixlore.dev>
In-Reply-To: <252555@nixpkgs.nixlore.dev>
References: <252555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252555/commits/a5456b83462df8988e77d5a18172d2e04b11c9d1
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bc5d5b1f14121..fac5e1fed0688 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9456,6 +9456,7 @@ with pkgs;
   ipinfo = callPackage ../tools/networking/ipinfo { };
 
   ipscan = callPackage ../tools/security/ipscan { };
+  # ipscan is commonly known under the name angryipscanner
   angryipscanner = ipscan;
 
   ipv6calc = callPackage ../tools/networking/ipv6calc { };
