From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] firefox-unwrapped: 111.0.1 -> 112.0
Date: Tue, 11 Apr 2023 20:48:15 +0000
Message-ID: <225809.patch.6dedf76331a6@nixpkgs.nixlore.dev>
In-Reply-To: <225809@nixpkgs.nixlore.dev>
References: <225809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225809/commits/6dedf76331a6db09a8ba23b4653cd0a84638295a
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.mozilla.org/en-US/firefox/112.0/releasenotes/
Fixes: CVE-2023-29531, CVE-2023-29533, CVE-2023-29535, CVE-2023-29536,
       CVE-2023-29537, CVE-2023-29538, CVE-2023-29539, CVE-2023-29540,
       CVE-2023-29541, CVE-2023-29543, CVE-2023-29544, CVE-2023-29546,
       CVE-2023-29547, CVE-2023-29548, CVE-2023-29549, CVE-2023-29550,
       CVE-2023-29551
(cherry picked from commit 24ccda1678d5bfddfda6b7c21bff3b418c9073e7)
---
 pkgs/applications/networking/browsers/firefox/packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/packages.nix b/pkgs/applications/networking/browsers/firefox/packages.nix
index bc4637b641a8..1ab9a10cea20 100644
--- a/pkgs/applications/networking/browsers/firefox/packages.nix
+++ b/pkgs/applications/networking/browsers/firefox/packages.nix
@@ -3,10 +3,10 @@
 rec {
   firefox = buildMozillaMach rec {
     pname = "firefox";
-    version = "111.0.1";
+    version = "112.0";
     src = fetchurl {
       url = "mirror://mozilla/firefox/releases/${version}/source/firefox-${version}.source.tar.xz";
-      sha512 = "b16c9399a19cb1de2d865a023d54fbe71c23a363ea4d36cd58f41f64f7ad04bc1b9d8a8448943417516e17337e0ee2afd370c29a72b51b0947161f4ffab6935f";
+      sha512 = "6b2bc8c0c93f3109da27168fe7e8f734c6ab4efb4ca56ff2d5e3a52659da71173bba2104037a000623833be8338621fca482f39f836e3910fe2996e6d0a68b39";
     };
 
     meta = {
