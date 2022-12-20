From: "jakobkukla" <jakob.kukla@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] doc: remove missing arg from emulateApp example
Date: Tue, 20 Dec 2022 09:19:49 +0000
Message-ID: <206982.patch.e734bc2add4c@nixpkgs.nixlore.dev>
In-Reply-To: <206982@nixpkgs.nixlore.dev>
References: <206982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206982/commits/e734bc2add4caf3df0339edcef2ce28e58e0467c
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ecdbd2a3fae182cc3e2a60621e50413e28f567b2)
---
 doc/languages-frameworks/android.section.md | 1 -
 1 file changed, 1 deletion(-)

diff --git a/doc/languages-frameworks/android.section.md b/doc/languages-frameworks/android.section.md
index 28128ead6631..15b8d3839b19 100644
--- a/doc/languages-frameworks/android.section.md
+++ b/doc/languages-frameworks/android.section.md
@@ -232,7 +232,6 @@ androidenv.emulateApp {
   platformVersion = "24";
   abiVersion = "armeabi-v7a"; # mips, x86, x86_64
   systemImageType = "default";
-  useGoogleAPIs = false;
   app = ./MyApp.apk;
   package = "MyApp";
   activity = "MainActivity";
