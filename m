From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemd-journal2gelf: unstable-2022-02-15 -> unstable-2023-03-10
Date: Sat, 01 Jul 2023 09:16:52 +0000
Message-ID: <240878.patch.1104614287bc@nixpkgs.nixlore.dev>
In-Reply-To: <240878@nixpkgs.nixlore.dev>
References: <240878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240878/commits/1104614287bc58398844e9fddfcdb1fda446d08c
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/systemd-journal2gelf/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/system/systemd-journal2gelf/default.nix b/pkgs/tools/system/systemd-journal2gelf/default.nix
index 21db5f5c72ff..ef7f5b039cfb 100644
--- a/pkgs/tools/system/systemd-journal2gelf/default.nix
+++ b/pkgs/tools/system/systemd-journal2gelf/default.nix
@@ -2,16 +2,16 @@
 
 buildGoModule rec {
   pname = "SystemdJournal2Gelf";
-  version = "unstable-2022-02-15";
+  version = "unstable-2023-03-10";
 
   src = fetchFromGitHub {
     owner = "parse-nl";
     repo = "SystemdJournal2Gelf";
-    rev = "86f9f41b26b6848345c2424fbf1ff907b876bb5b";
-    sha256 = "sha256-xsrKuZVN6Eb0vG98LbQnFqNxHthv+uL/h2HCDiFY0Oo=";
+    rev = "863a15df5ed2d50365bb9c27424e3b118ce404c0";
+    hash = "sha256-AwJq0xZAoIpBz9kGERfmZZTn28LbAKIl3gUsFKL3yvs=";
   };
 
-  vendorSha256 = null;
+  vendorHash = null;
 
   ldflags = [ "-s" "-w" ];
 
