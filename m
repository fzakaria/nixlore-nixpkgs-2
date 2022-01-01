From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/thelounge: add winter to maintainers
Date: Sat, 01 Jan 2022 05:23:08 +0000
Message-ID: <153038.patch.0028d75b1c91@nixpkgs.nixlore.dev>
In-Reply-To: <153038@nixpkgs.nixlore.dev>
References: <153038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153038/commits/0028d75b1c912e4bcbae870e40ee8fd553f32a17
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/thelounge.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/networking/thelounge.nix b/nixos/modules/services/networking/thelounge.nix
index f330c61db242..9a366c97fcb6 100644
--- a/nixos/modules/services/networking/thelounge.nix
+++ b/nixos/modules/services/networking/thelounge.nix
@@ -94,4 +94,8 @@ in
 
     environment.systemPackages = [ pkgs.thelounge ];
   };
+
+  meta = {
+    maintainers = with lib.maintainers; [ winter ];
+  };
 }
