From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nifi: mark with knownVulnerabilities CVE-2023-22832
Date: Sat, 11 Mar 2023 11:05:36 +0000
Message-ID: <220640.patch.bd18fd290e9c@nixpkgs.nixlore.dev>
In-Reply-To: <220640@nixpkgs.nixlore.dev>
References: <220640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220640/commits/bd18fd290e9cd75a5b515ffc9bc2959e389c40b8
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/nifi/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/web-apps/nifi/default.nix b/pkgs/servers/web-apps/nifi/default.nix
index fafff0201060..544cf683f3f2 100644
--- a/pkgs/servers/web-apps/nifi/default.nix
+++ b/pkgs/servers/web-apps/nifi/default.nix
@@ -41,5 +41,6 @@ stdenv.mkDerivation rec {
     homepage = "https://nifi.apache.org";
     platforms = [ "x86_64-linux" ];
     maintainers = with maintainers; [ izorkin ];
+    knownVulnerabilities = [ "CVE-2023-22832" ];
   };
 }
