From: "kpe" <kpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fixing hash
Date: Wed, 17 May 2023 22:11:14 +0000
Message-ID: <232504.patch.107ba327e2b1@nixpkgs.nixlore.dev>
In-Reply-To: <232504@nixpkgs.nixlore.dev>
References: <232504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232504/commits/107ba327e2b1f7c4a3f2012feeec4333ec122996
X-GitHub-Login: kpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/bcompare/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/bcompare/default.nix b/pkgs/applications/version-management/bcompare/default.nix
index 01175fd98c60..b1600dfb8fe6 100644
--- a/pkgs/applications/version-management/bcompare/default.nix
+++ b/pkgs/applications/version-management/bcompare/default.nix
@@ -11,7 +11,7 @@ let
   srcs = {
     x86_64-linux = fetchurl {
       url = "https://www.scootersoftware.com/files/${pname}-${version}_amd64.deb";
-      hash = "sha256-PdriIn6eh1maESAAGBI+wgc6JVg85ZTZz9gB/+RiDK0=";
+      hash = "sha256-1+f/AfyJ8Z80WR4cs1JDjTquTR1mGAUOd27vniSeA0k=";
     };
 
     x86_64-darwin = fetchurl {
