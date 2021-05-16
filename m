From: "Uri Baghin" <uri@canva.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/tools/misc/opentelemetry-collector/default.nix
Date: Sun, 16 May 2021 11:38:54 +0000
Message-ID: <123232.patch.7bb30a2bc4e6@nixpkgs.nixlore.dev>
In-Reply-To: <123232@nixpkgs.nixlore.dev>
References: <123232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123232/commits/7bb30a2bc4e6c5789457b9ae5038d145d46b7a8b
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/tools/misc/opentelemetry-collector/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/opentelemetry-collector/default.nix b/pkgs/tools/misc/opentelemetry-collector/default.nix
index 133d17784b00..7c730c8c4a57 100644
--- a/pkgs/tools/misc/opentelemetry-collector/default.nix
+++ b/pkgs/tools/misc/opentelemetry-collector/default.nix
@@ -10,7 +10,7 @@ buildGoModule rec {
 
   src = fetchFromGitHub {
     owner = "open-telemetry";
-    repo = "${pname}-contrib";
+    repo = "opentelemetry-collector-contrib";
     rev = "v${version}";
     sha256 = "03713b4bkhcz61maz0r5mkd36kv3rq8rji3qcpi9zf5bkkjs1yzb";
   };
