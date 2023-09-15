From: "followin" <dlike.version10@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] jetbrains-rust-rover: fix url template
Date: Fri, 15 Sep 2023 12:10:30 +0000
Message-ID: <255283.patch.2dd73a789c91@nixpkgs.nixlore.dev>
In-Reply-To: <255283@nixpkgs.nixlore.dev>
References: <255283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255283/commits/2dd73a789c910d34ecddf091d6444242f3346d74
X-GitHub-Login: Followin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/jetbrains/versions.json | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/versions.json b/pkgs/applications/editors/jetbrains/versions.json
index 7d43ee08f521..86efb70c2e4f 100644
--- a/pkgs/applications/editors/jetbrains/versions.json
+++ b/pkgs/applications/editors/jetbrains/versions.json
@@ -107,7 +107,7 @@
     },
     "rust-rover": {
       "update-channel": "RustRover EAP",
-      "url-template": "https://download.jetbrains.com/rustrover/RustRover-{build_number}.tar.gz",
+      "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}.tar.gz",
       "version": "2023.2",
       "sha256": "5a51bcae179467e9c6440bc0c31bffd27c6fc58d593a0cbecd5aeb51508d27b6",
       "url": "https://download.jetbrains.com/rustrover/RustRover-232.9921.46.tar.gz",
@@ -230,7 +230,7 @@
     },
     "rust-rover": {
       "update-channel": "RustRover EAP",
-      "url-template": "https://download.jetbrains.com/rustrover/RustRover-{build_number}.dmg",
+      "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}.dmg",
       "version": "2023.2",
       "sha256": "4c7193acf07f44b91512d8b4c04c88068b8599e76150a81dfd728046910a0929",
       "url": "https://download.jetbrains.com/rustrover/RustRover-232.9921.46.dmg",
@@ -353,7 +353,7 @@
     },
     "rust-rover": {
       "update-channel": "RustRover EAP",
-      "url-template": "https://download.jetbrains.com/rustrover/RustRover-{build_number}-aarch64.dmg",
+      "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}-aarch64.dmg",
       "version": "2023.2",
       "sha256": "7f01fef11d89c6c6c870a79007607babde40f7a958b7103d1028aa760ed713b7",
       "url": "https://download.jetbrains.com/rustrover/RustRover-232.9921.46-aarch64.dmg",
