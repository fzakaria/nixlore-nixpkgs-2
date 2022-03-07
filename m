From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/libraries/google-cloud-cpp/default.nix
Date: Mon, 07 Mar 2022 20:22:01 +0000
Message-ID: <163205.patch.4e30fddd2701@nixpkgs.nixlore.dev>
In-Reply-To: <163205@nixpkgs.nixlore.dev>
References: <163205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163205/commits/4e30fddd2701f62790fc3112be2a50ba6d0b966c
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/google-cloud-cpp/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/libraries/google-cloud-cpp/default.nix b/pkgs/development/libraries/google-cloud-cpp/default.nix
index 6ae003ba4bce..8758daf9c3ab 100644
--- a/pkgs/development/libraries/google-cloud-cpp/default.nix
+++ b/pkgs/development/libraries/google-cloud-cpp/default.nix
@@ -25,7 +25,6 @@ let
     repo = "googleapis";
     rev = googleapisRev;
     hash = "sha256-sIQVFQhE3Ae6ia45apzdgtwzglMM4hFZ8efNAhMO5ZY=";
-
   };
   excludedTests = builtins.fromTOML (builtins.readFile ./skipped_tests.toml);
 in
