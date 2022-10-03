From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] awscli: override best practice
Date: Mon, 03 Oct 2022 10:25:46 +0000
Message-ID: <194205.patch.2f43e2187cfb@nixpkgs.nixlore.dev>
In-Reply-To: <194205@nixpkgs.nixlore.dev>
References: <194205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194205/commits/2f43e2187cfb3de8cfd5e01a82b143ecd3752995
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the recommended way. It won't actually matter here though.
---
 pkgs/tools/admin/awscli/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/admin/awscli/default.nix b/pkgs/tools/admin/awscli/default.nix
index 532317dd27cd..3c07316e45c1 100644
--- a/pkgs/tools/admin/awscli/default.nix
+++ b/pkgs/tools/admin/awscli/default.nix
@@ -30,6 +30,7 @@ let
         '';
       });
     };
+    self = py;
   };
 
 in
