From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/licenses: Business Source License 1.1 is redistributable
Date: Sat, 20 May 2023 17:01:53 +0000
Message-ID: <233050.patch.f5b67921f624@nixpkgs.nixlore.dev>
In-Reply-To: <233050@nixpkgs.nixlore.dev>
References: <233050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233050/commits/f5b67921f62451eb35448b7b7c83ee078974ac9a
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is written in its text, still unfree though and cannot be used for *production*.
---
 lib/licenses.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index b3ea106e954a..d694ab772457 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -202,6 +202,7 @@ in mkLicense lset) ({
     fullName = "Business Source License 1.1";
     url = "https://mariadb.com/bsl11";
     free = false;
+    redistributable = true;
   };
 
   caossl = {
