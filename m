From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rbw: 0.4.6 -> 0.5.0
Date: Sat, 17 Oct 2020 18:27:58 +0000
Message-ID: <100858.patch.1f319ea6ad58@nixpkgs.nixlore.dev>
In-Reply-To: <100858@nixpkgs.nixlore.dev>
References: <100858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100858/commits/1f319ea6ad58ab9377f729598eedfd6c9bb8e763
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/rbw/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/security/rbw/default.nix b/pkgs/tools/security/rbw/default.nix
index dd7d96c361a9..c8a55e3c25e6 100644
--- a/pkgs/tools/security/rbw/default.nix
+++ b/pkgs/tools/security/rbw/default.nix
@@ -20,15 +20,15 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "rbw";
-  version = "0.4.6";
+  version = "0.5.0";
 
   src = fetchCrate {
     inherit version;
     crateName = "${pname}";
-    sha256 = "0vq7cwk3i57fvn54q2rgln74j4p9vqm5zyhap94s73swjywicwk0";
+    sha256 = "0p37kwkp153mkns4bh7k7gnksk6c31214wlw3faf42daav32mmgw";
   };
 
-  cargoSha256 = "1h253ncick2v9aki5rf1bdrg5rj3h4nrvx5q01gw03cgwnqvyiiy";
+  cargoSha256 = "1vkgh0995xx0hr96mnzmdgd15gs6da7ynywqcjgcw5kr48bf1063";
 
   nativeBuildInputs = [
     pkgconfig
@@ -74,6 +74,5 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://crates.io/crates/rbw";
     license = licenses.mit;
     maintainers = with maintainers; [ albakham luc65r ];
-    platforms = platforms.all;
   };
 }
