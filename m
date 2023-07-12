From: "Jiuyang Liu" <liu@jiuyang.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] add dummy mps aarch64 linux
Date: Wed, 12 Jul 2023 11:21:16 +0000
Message-ID: <243053.patch.688a4ff5551b@nixpkgs.nixlore.dev>
In-Reply-To: <243053@nixpkgs.nixlore.dev>
References: <243053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243053/commits/688a4ff5551b605e4921ca9d459dfa8a75484ca7
X-GitHub-Login: sequencer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/jetbrains/versions.json | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/applications/editors/jetbrains/versions.json b/pkgs/applications/editors/jetbrains/versions.json
index cbe6917a7a4f..74bbc30cbf4d 100644
--- a/pkgs/applications/editors/jetbrains/versions.json
+++ b/pkgs/applications/editors/jetbrains/versions.json
@@ -171,6 +171,14 @@
       "url": "https://download.jetbrains.com/idea/ideaIU-2023.2-aarch64.tar.gz",
       "build_number": "232.8660.185"
     },
+    "mps": {
+      "update-channel": "MPS RELEASE",
+      "url-template": "https://download.jetbrains.com/mps/{versionMajorMinor}/MPS-{version}-aarch64.tar.gz",
+      "version": "2022.3",
+      "sha256": "AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA",
+      "url": "https://download.jetbrains.com/mps/2022.3/MPS-2022.3-aarch64.tar.gz",
+      "build_number": "223.8836.1185"
+    },
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}-aarch64.tar.gz",
