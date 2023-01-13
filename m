From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yubikey-agent: unstable-2022-03-17 -> 0.1.6
Date: Fri, 13 Jan 2023 06:07:13 +0000
Message-ID: <210490.patch.9a4a075548f6@nixpkgs.nixlore.dev>
In-Reply-To: <210490@nixpkgs.nixlore.dev>
References: <210490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210490/commits/9a4a075548f6882aa0228f30602d9a720c379c37
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/FiloSottile/yubikey-agent/compare/205a7ef2554625c7494038600d963123d6311873...v0.1.6
(cherry picked from commit dfd957c8192967bb5dc3425f4bfb4ebae9dc7646)
---
 pkgs/tools/security/yubikey-agent/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/security/yubikey-agent/default.nix b/pkgs/tools/security/yubikey-agent/default.nix
index c4a9dfd5b0fd..76f63e58222b 100644
--- a/pkgs/tools/security/yubikey-agent/default.nix
+++ b/pkgs/tools/security/yubikey-agent/default.nix
@@ -3,12 +3,12 @@
 buildGoModule rec {
   pname = "yubikey-agent";
 
-  version = "unstable-2022-03-17";
+  version = "0.1.6";
   src = fetchFromGitHub {
     owner = "FiloSottile";
     repo = "yubikey-agent";
-    rev = "205a7ef2554625c7494038600d963123d6311873";
-    sha256 = "sha256-wJpN63KY5scmez6yYFsIr3JLEUB+YSl/XvoatIIeRI0=";
+    rev = "v${version}";
+    sha256 = "sha256-Knk1ipBOzjmjrS2OFUMuxi1TkyDcSYlVKezDWT//ERY=";
   };
 
   buildInputs =
@@ -21,7 +21,7 @@ buildGoModule rec {
     substituteInPlace main.go --replace 'notify-send' ${libnotify}/bin/notify-send
   '';
 
-  vendorSha256 = "sha256-SnjbkDPVjAnCbM2nLqBsuaPZwOmvDTKiUbi/93BlWVQ=";
+  vendorSha256 = "sha256-+IRPs3wm3EvIgfQRpzcVpo2JBaFQlyY/RI1G7XfVS84=";
 
   doCheck = false;
 
