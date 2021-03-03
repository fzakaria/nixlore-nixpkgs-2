From: "rychale" <alexey.a.rychkov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spdlog 1.8.1 -> 1.8.2
Date: Wed, 03 Mar 2021 11:26:36 +0000
Message-ID: <114972.patch.61e3bd3fda52@nixpkgs.nixlore.dev>
In-Reply-To: <114972@nixpkgs.nixlore.dev>
References: <114972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114972/commits/61e3bd3fda52ff091ea9b1309f998b5a0edf7f0b
X-GitHub-Login: rychale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/spdlog/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/spdlog/default.nix b/pkgs/development/libraries/spdlog/default.nix
index 7b6c98bebe80..0fe1ce442fdc 100644
--- a/pkgs/development/libraries/spdlog/default.nix
+++ b/pkgs/development/libraries/spdlog/default.nix
@@ -49,8 +49,8 @@ let
 in
 {
   spdlog_1 = generic {
-    version = "1.8.1";
-    sha256 = "sha256-EyZhYgcdtZC+vsOUKShheY57L0tpXltduHWwaoy6G9k=";
+    version = "1.8.2";
+    sha256 = "sha256-vYled5Z9fmxuO9193lefpFzIHAiSgvYn2iOfneLidQ8=";
   };
 
   spdlog_0 = generic {
