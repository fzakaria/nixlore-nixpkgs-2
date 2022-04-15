From: "Nicolas M" <penguwin@penguwin.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] melt: 0.2.0 -> 0.3.0
Date: Fri, 15 Apr 2022 18:35:21 +0000
Message-ID: <168812.patch.5d05f3acf015@nixpkgs.nixlore.dev>
In-Reply-To: <168812@nixpkgs.nixlore.dev>
References: <168812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168812/commits/5d05f3acf015f6ac10a1a4acac661893ca8068ac
X-GitHub-Login: penguwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/melt/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/melt/default.nix b/pkgs/tools/security/melt/default.nix
index 846b70b87538..5690958848c0 100644
--- a/pkgs/tools/security/melt/default.nix
+++ b/pkgs/tools/security/melt/default.nix
@@ -2,16 +2,16 @@
 
 buildGoModule rec {
   pname = "melt";
-  version = "0.2.0";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "charmbracelet";
     repo = "melt";
     rev = "v${version}";
-    sha256 = "sha256-HambmUodAwgi1/r/Nj7P7gXNK5pyBO3omMZ9ZvSK7cc=4";
+    sha256 = "sha256-I1LNCrJo3Ihh03aTUG0QhS6ySuMqNJJGyZ8XZzClDlU=";
   };
 
-  vendorSha256 = "sha256-1f3QBbWaTiplEp/4ihds1PwrEnoq/81TzlT46TufGFs=";
+  vendorSha256 = "sha256-eRFWDyXN2c5VSxYOE12sczYP3rGtzLjY9M2DQgHNFyA=";
 
   ldflags = [ "-s" "-w" "-X=main.Version=${version}" ];
 
