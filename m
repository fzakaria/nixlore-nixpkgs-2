From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] listmonk: 2.2.0 -> 2.3.0
Date: Tue, 29 Nov 2022 05:41:22 +0000
Message-ID: <203558.patch.0e13681c4ac1@nixpkgs.nixlore.dev>
In-Reply-To: <203558@nixpkgs.nixlore.dev>
References: <203558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203558/commits/0e13681c4ac14e4b1456a0a87f9ab1fda904c369
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mail/listmonk/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/mail/listmonk/default.nix b/pkgs/servers/mail/listmonk/default.nix
index 97ec1924c2a8..00493df5975d 100644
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
+    sha256 = "sha256-jhUibw6SP+BfqmUgxaJ4tDynnew5twMRKYXlezJwq40=";
   };
 
-  vendorSha256 = "sha256-qeBuDM3REUxgu3ty02d7qsULH04USE0JUvBrtVnW8vg=";
+  vendorSha256 = "sha256-FmvSSRdOAW0mpBG454I7dYPY9crda2iTcA0UpJin6G8=";
 
   nativeBuildInputs = [
     stuffbin
