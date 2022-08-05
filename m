From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ferdi: Note CVE-2022-32320 in knownVulnerabilities
Date: Fri, 05 Aug 2022 07:49:49 +0000
Message-ID: <185195.patch.ae36fbe7f946@nixpkgs.nixlore.dev>
In-Reply-To: <185195@nixpkgs.nixlore.dev>
References: <185195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185195/commits/ae36fbe7f946b2cef58c5b26ef602242c80ee654
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/ferdi/default.nix            | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/networking/instant-messengers/ferdi/default.nix b/pkgs/applications/networking/instant-messengers/ferdi/default.nix
index edd05a83ad63..82f808be3b6e 100644
--- a/pkgs/applications/networking/instant-messengers/ferdi/default.nix
+++ b/pkgs/applications/networking/instant-messengers/ferdi/default.nix
@@ -31,5 +31,8 @@ mkFranzDerivation' rec {
     maintainers = with maintainers; [ davidtwco ma27 ];
     platforms = [ "x86_64-linux" ];
     hydraPlatforms = [ ];
+    knownVulnerabilities = [
+      "CVE-2022-32320"
+    ];
   };
 }
