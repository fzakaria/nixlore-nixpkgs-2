From: =?utf-8?q?Niels_Kristian_Lysh=C3=B8j_Jensen?= <n@nk.je>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] protonvpn-cli: update meta and src repo
Date: Mon, 05 Jul 2021 15:45:12 +0000
Message-ID: <129333.patch.268fe75b308d@nixpkgs.nixlore.dev>
In-Reply-To: <129333@nixpkgs.nixlore.dev>
References: <129333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129333/commits/268fe75b308d151c3ef76b7d09690135d31ca954
X-GitHub-Login: NKJe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/protonvpn-cli/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/protonvpn-cli/default.nix b/pkgs/applications/networking/protonvpn-cli/default.nix
index a13f84096863..637254916e4b 100644
--- a/pkgs/applications/networking/protonvpn-cli/default.nix
+++ b/pkgs/applications/networking/protonvpn-cli/default.nix
@@ -6,7 +6,7 @@ python3Packages.buildPythonApplication rec {
 
   src = fetchFromGitHub {
     owner = "protonvpn";
-    repo = "linux-cli";
+    repo = "linux-cli-community";
     rev = "v${version}";
     sha256 = "0y7v9ikrmy5dbjlpbpacp08gy838i8z54m8m4ps7ldk1j6kyia3n";
   };
@@ -28,9 +28,9 @@ python3Packages.buildPythonApplication rec {
 
   meta = with lib; {
     description = "Linux command-line client for ProtonVPN";
-    homepage = "https://github.com/protonvpn/linux-cli";
+    homepage = "https://github.com/ProtonVPN/linux-cli-community";
     maintainers = with maintainers; [ jtcoolen jefflabonte shamilton ];
-    license = licenses.gpl3;
+    license = licenses.gpl3Plus;
     platforms = platforms.linux;
   };
 }
