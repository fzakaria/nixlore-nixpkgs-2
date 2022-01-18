From: "Luc Perkins" <lucperkins@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Use prefixed SHA256 instead of non-prefixed
Date: Tue, 18 Jan 2022 20:29:38 +0000
Message-ID: <155518.patch.eb592e5cc279@nixpkgs.nixlore.dev>
In-Reply-To: <155518@nixpkgs.nixlore.dev>
References: <155518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155518/commits/eb592e5cc279565f6a233ba7e639f5ebd32d5cd6
X-GitHub-Login: lucperkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/buf/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/buf/default.nix b/pkgs/development/tools/buf/default.nix
index eee3e579c342..514607317840 100644
--- a/pkgs/development/tools/buf/default.nix
+++ b/pkgs/development/tools/buf/default.nix
@@ -15,7 +15,7 @@ buildGoModule rec {
     owner = "bufbuild";
     repo = pname;
     rev = "v${version}";
-    sha256 = "06ky7p516wzqmsiv3g27waqv1fj85rpjv6fvwx1f4am8fhd5mb2p";
+    sha256 = "sha256-V6xaGnSoKuJC59uZLW8uSLqwseJHvLGjrvhzE8o9fho=";
   };
   vendorSha256 = "sha256-442NHTREM2zC8VA7zAV35YSwX1lM/BXnx6p8a+avzps=";
 
