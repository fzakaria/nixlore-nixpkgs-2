From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] limesurvey: add knownVulnerabilities CVE-2022-48008 & CVE-2022-48010
Date: Fri, 03 Feb 2023 20:41:39 +0000
Message-ID: <214415.patch.9cb42118960a@nixpkgs.nixlore.dev>
In-Reply-To: <214415@nixpkgs.nixlore.dev>
References: <214415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214415/commits/9cb42118960a0d4b6d5f92c33eb06bc1eb364134
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7fdbf909208e42bc190ba10972f837682e102526)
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
