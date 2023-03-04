From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] listmonk: 2.2.0 -> 2.3.0
Date: Sat, 04 Mar 2023 17:07:56 +0000
Message-ID: <219528.patch.39770732723f@nixpkgs.nixlore.dev>
In-Reply-To: <219528@nixpkgs.nixlore.dev>
References: <219528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219528/commits/39770732723f53afde0d35d0a76a8e855dfbe1a7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mail/listmonk/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/mail/listmonk/default.nix b/pkgs/servers/mail/listmonk/default.nix
index 97ec1924c2a8..11ef19e882a4 100644
--- a/pkgs/servers/mail/listmonk/default.nix
+++ b/pkgs/servers/mail/listmonk/default.nix
@@ -2,16 +2,16 @@
 
 buildGoModule rec {
   pname = "listmonk";
-  version = "2.2.0";
+  version = "2.3.0";
 
   src = fetchFromGitHub {
     owner = "knadh";
     repo = "listmonk";
     rev = "v${version}";
-    sha256 = "sha256-dtIM0dkr8y+GbyCqrBlR5VRq6qMiZdmQyFvIoVY1eUg=";
+    sha256 = "sha256-ttAkUZ8gSJ2WBxbh1n6yIrjpzbPKMUEdJa7YEDtAC3s=";
   };
 
-  vendorSha256 = "sha256-qeBuDM3REUxgu3ty02d7qsULH04USE0JUvBrtVnW8vg=";
+  vendorHash = "sha256-FmvSSRdOAW0mpBG454I7dYPY9crda2iTcA0UpJin6G8=";
 
   nativeBuildInputs = [
     stuffbin
