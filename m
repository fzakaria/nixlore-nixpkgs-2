From: "Bernardo Meurer" <bernardo@meurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixVersions.nix_2_16: init at 2.16.0
Date: Wed, 31 May 2023 15:52:35 +0000
Message-ID: <235221.patch.6964ee2bea80@nixpkgs.nixlore.dev>
In-Reply-To: <235221@nixpkgs.nixlore.dev>
References: <235221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235221/commits/6964ee2bea80cb60643a57a26c7107331686bb52
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 2e8a288c1490..473d941ff780 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -182,6 +182,11 @@ in lib.makeExtensible (self: {
     hash = "sha256-o7bxsNeq2LF6/dTl+lT2k50bSItkID80/uoZYVtlxro=";
   };
 
+  nix_2_16 = common {
+    version = "2.16.0";
+    hash = "sha256-KjcQkI2HgbP7KOlHxb2DvyHISQXo2OExvvjqTyK7P0o=";
+  };
+
   stable = self.nix_2_13;
 
   unstable = self.nix_2_15;
