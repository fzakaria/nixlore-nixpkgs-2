From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs-17_x: 17.0.1 -> 17.1.0
Date: Sun, 14 Nov 2021 06:06:49 +0000
Message-ID: <145865.patch.3067b83e1470@nixpkgs.nixlore.dev>
In-Reply-To: <145865@nixpkgs.nixlore.dev>
References: <145865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145865/commits/3067b83e14704218f8badd9f437a79aa2455d88c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/v17.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/nodejs/v17.nix b/pkgs/development/web/nodejs/v17.nix
index e417582b16a9..d1254ed48a29 100644
--- a/pkgs/development/web/nodejs/v17.nix
+++ b/pkgs/development/web/nodejs/v17.nix
@@ -7,7 +7,7 @@ let
 in
 buildNodejs {
   inherit enableNpm;
-  version = "17.0.1";
-  sha256 = "071lhqbn103rnn8avqmqwnn2k4yqgcymx624f23k8z6bfbw81i3f";
+  version = "17.1.0";
+  sha256 = "1iyazwpgv3pxqh7zz3s87qwrbahifrj9sj1a2vwhkc4jxcvkz03b";
   patches = [ ./disable-darwin-v8-system-instrumentation.patch ];
 }
