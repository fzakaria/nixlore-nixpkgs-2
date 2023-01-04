From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] home-assistant: update component-packages
Date: Wed, 04 Jan 2023 22:16:38 +0000
Message-ID: <209097.patch.7fa675ecd2ea@nixpkgs.nixlore.dev>
In-Reply-To: <209097@nixpkgs.nixlore.dev>
References: <209097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209097/commits/7fa675ecd2ea086ddf0218433855ea7df5e1dd71
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index dee4a13077ac..941855477590 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -1233,8 +1233,9 @@
     "google_assistant_sdk" = ps: with ps; [
       aiohttp-cors
       fnvhash
+      gassist-text
       sqlalchemy
-    ]; # missing inputs: gassist-text
+    ];
     "google_cloud" = ps: with ps; [
       google-cloud-texttospeech
     ];
@@ -4310,6 +4311,7 @@
     "goodwe"
     "google"
     "google_assistant"
+    "google_assistant_sdk"
     "google_domains"
     "google_pubsub"
     "google_sheets"
