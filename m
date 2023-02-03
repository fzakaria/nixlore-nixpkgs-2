From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] limesurvey: add knownVulnerabilities CVE-2022-48008 & CVE-2022-48010
Date: Fri, 03 Feb 2023 19:26:45 +0000
Message-ID: <214406.patch.7fdbf909208e@nixpkgs.nixlore.dev>
In-Reply-To: <214406@nixpkgs.nixlore.dev>
References: <214406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214406/commits/7fdbf909208e42bc190ba10972f837682e102526
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/limesurvey/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/servers/limesurvey/default.nix b/pkgs/servers/limesurvey/default.nix
index d74e1a0fab64..2a5a0a2308b6 100644
--- a/pkgs/servers/limesurvey/default.nix
+++ b/pkgs/servers/limesurvey/default.nix
@@ -37,5 +37,9 @@ stdenv.mkDerivation rec {
     homepage = "https://www.limesurvey.org";
     maintainers = with maintainers; [offline];
     platforms = with platforms; unix;
+    knownVulnerabilities = [
+      "CVE-2022-48008"
+      "CVE-2022-48010"
+    ];
   };
 }
