From: "cmacrae" <hi@cmacr.ae>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yabai: 3.1.1 -> 3.1.2
Date: Mon, 08 Jun 2020 23:20:56 +0000
Message-ID: <89856.patch.154fc03194bf@nixpkgs.nixlore.dev>
In-Reply-To: <89856@nixpkgs.nixlore.dev>
References: <89856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89856/commits/154fc03194bf731eee11ed85aaa7db0b813fc0a8
X-GitHub-Login: cmacrae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/yabai/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/darwin/yabai/default.nix b/pkgs/os-specific/darwin/yabai/default.nix
index 7f961a20c084..b4a7fc4c695c 100644
--- a/pkgs/os-specific/darwin/yabai/default.nix
+++ b/pkgs/os-specific/darwin/yabai/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "yabai";
-  version = "3.1.1";
+  version = "3.1.2";
 
   src = fetchFromGitHub {
     owner = "koekeishiya";
     repo = pname;
     rev = "v${version}";
-    sha256 = "0b0v0c6h59siwjwxacb963nvybnwhvl7yaqflabiak7k5wvb964r";
+    sha256 = "01vkx8nqds4f7nnzml4qf976xm89w6psxbpswkn98r5k03zfa8r0";
   };
 
   buildInputs = [ Carbon Cocoa ScriptingBridge ];
