From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixVersions.stable: 2.12 -> 2.13
Date: Tue, 17 Jan 2023 21:37:12 +0000
Message-ID: <211290.patch.fe2aa93b5cfb@nixpkgs.nixlore.dev>
In-Reply-To: <211290@nixpkgs.nixlore.dev>
References: <211290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211290/commits/fe2aa93b5cfb0ab6472650fdda2a7bf0b58c9a57
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index d8dba67d39b0..514843790c21 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -111,7 +111,7 @@ in lib.makeExtensible (self: {
     sha256 = "sha256-uXh4+xjJUHQSCg+LHh6+SSYtMdjKQiTXMZ4uZFwzdq4=";
   };
 
-  stable = self.nix_2_12;
+  stable = self.nix_2_13;
 
   unstable = self.stable;
 })
