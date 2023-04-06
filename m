From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mark: 8.9 -> 9.0.3
Date: Thu, 06 Apr 2023 20:01:14 +0000
Message-ID: <225038.patch.400fc5a638b0@nixpkgs.nixlore.dev>
In-Reply-To: <225038@nixpkgs.nixlore.dev>
References: <225038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225038/commits/400fc5a638b0162948d1f077730163b2f36fd415
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/mark/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/text/mark/default.nix b/pkgs/tools/text/mark/default.nix
index cc743cec8b82..3b46eac19f41 100644
--- a/pkgs/tools/text/mark/default.nix
+++ b/pkgs/tools/text/mark/default.nix
@@ -2,16 +2,16 @@
 
 buildGoModule rec {
   pname = "mark";
-  version = "8.9";
+  version = "9.0.3";
 
   src = fetchFromGitHub {
     owner  = "kovetskiy";
     repo   = "mark";
     rev    = version;
-    sha256 = "sha256-mtATdRUNTBXy/r7VoxHi1SNTv8fGz7svil6dOkqq5Bk=";
+    sha256 = "sha256-9YEiTHxXcUMlIDIATzpZZMtOfuv69fFYDUQcjtL51l0=";
   };
 
-  vendorHash = "sha256-V14i+8h0HxxHVDNfgaHUxdzEnB+mKL5iGjBwMjPDZ9s=";
+  vendorHash = "sha256-YLAx1Khfifo9H4u7Cu7wNLhDO/6QXKYiKm1Ea1oh9uU=";
 
   ldflags = [ "-s" "-w" "-X main.version=${version}" ];
 
