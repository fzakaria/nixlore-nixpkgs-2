From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] no platform for cr16
Date: Thu, 29 Oct 2020 13:58:13 +0000
Message-ID: <102049.patch.6138c61cfeb1@nixpkgs.nixlore.dev>
In-Reply-To: <102049@nixpkgs.nixlore.dev>
References: <102049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102049/commits/6138c61cfeb14d0a9f3e331ff60dd2152a97137e
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/examples.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index 9264886fb6ef..0aacfc655b66 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -137,6 +137,7 @@ rec {
   cr16 = {
     config = "cr16-elf";
     libc = "newlib";
+    platform = {};
   };
 
   vc4 = {
