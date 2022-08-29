From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixVersions.stable: 2.10 -> 2.11
Date: Mon, 29 Aug 2022 07:09:19 +0000
Message-ID: <188777.patch.6e56024e67fb@nixpkgs.nixlore.dev>
In-Reply-To: <188777@nixpkgs.nixlore.dev>
References: <188777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188777/commits/6e56024e67fb31c07d3531965d6c9210e638e84b
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 55334ae68c46..b3b2bc7c9b7a 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -90,7 +90,7 @@ in lib.makeExtensible (self: {
     patches = [ ./patches/flaky-tests.patch ];
   };
 
-  stable = self.nix_2_10;
+  stable = self.nix_2_11;
 
   unstable = self.stable;
 })
