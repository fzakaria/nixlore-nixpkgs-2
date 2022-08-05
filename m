From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ferdi: Note CVE-2022-32320 in knownVulnerabilities
Date: Fri, 05 Aug 2022 21:14:12 +0000
Message-ID: <185304.patch.60b88134af82@nixpkgs.nixlore.dev>
In-Reply-To: <185304@nixpkgs.nixlore.dev>
References: <185304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185304/commits/60b88134af8277fdfa01605ea853e76938f86a28
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ae36fbe7f946b2cef58c5b26ef602242c80ee654)
---
 .../networking/instant-messengers/ferdi/default.nix            | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/networking/instant-messengers/ferdi/default.nix b/pkgs/applications/networking/instant-messengers/ferdi/default.nix
index 90ab331426a0..ca2f82d186eb 100644
--- a/pkgs/applications/networking/instant-messengers/ferdi/default.nix
+++ b/pkgs/applications/networking/instant-messengers/ferdi/default.nix
@@ -30,5 +30,8 @@ mkFranzDerivation' rec {
     maintainers = with maintainers; [ davidtwco ma27 ];
     platforms = [ "x86_64-linux" ];
     hydraPlatforms = [ ];
+    knownVulnerabilities = [
+      "CVE-2022-32320"
+    ];
   };
 }
