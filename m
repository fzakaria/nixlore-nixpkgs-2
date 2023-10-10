From: =?utf-8?q?Ho=C3=A0ng_Minh_Th=E1=BA=AFng?= <github@banphim.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slack-term: update from 0.5.0 to latest master
Date: Tue, 10 Oct 2023 03:39:11 +0000
Message-ID: <260123.patch.883eeeffc8ae@nixpkgs.nixlore.dev>
In-Reply-To: <260123@nixpkgs.nixlore.dev>
References: <260123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260123/commits/883eeeffc8ae3c9475b1e85b577c235dbb182081
X-GitHub-Login: myguidingstar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream has not cut a release, but current 0.5.0 tag is unusable with "Unsupported block type" errors.
---
 .../networking/instant-messengers/slack-term/default.nix    | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/slack-term/default.nix b/pkgs/applications/networking/instant-messengers/slack-term/default.nix
index 2750336cf1d1..7737383cd6d2 100644
--- a/pkgs/applications/networking/instant-messengers/slack-term/default.nix
+++ b/pkgs/applications/networking/instant-messengers/slack-term/default.nix
@@ -2,13 +2,13 @@
 
 buildGoModule rec {
   pname = "slack-term";
-  version = "0.5.0";
+  version = "0.5.0-master";
 
   src = fetchFromGitHub {
     owner = "erroneousboat";
     repo = "slack-term";
-    rev = "v${version}";
-    sha256 = "1fbq7bdhy70hlkklppimgdjamnk0v059pg73xm9ax1f4616ki1m6";
+    rev = "c19c20a3e5c597d6d60582fcba1a3523415e8fe4";
+    sha256 = "D+3qpRJkADTZyDxQQSFFKZz2WVQIaR8fzS7S90vMlLk=";
   };
   vendorHash = null;
 
