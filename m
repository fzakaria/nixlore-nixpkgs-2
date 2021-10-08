From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cdk-go: set meta.mainProgram
Date: Fri, 08 Oct 2021 07:05:21 +0000
Message-ID: <140946.patch.9bf9e3423be5@nixpkgs.nixlore.dev>
In-Reply-To: <140946@nixpkgs.nixlore.dev>
References: <140946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140946/commits/9bf9e3423be57473c70bf588ffd2711663d7d02c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/cdk-go/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/security/cdk-go/default.nix b/pkgs/tools/security/cdk-go/default.nix
index 5b0472a7d55b..465b987ec74f 100644
--- a/pkgs/tools/security/cdk-go/default.nix
+++ b/pkgs/tools/security/cdk-go/default.nix
@@ -24,5 +24,6 @@ buildGoModule rec {
     homepage = "https://github.com/cdk-team/CDK";
     license = with licenses; [ gpl2Only ];
     maintainers = with maintainers; [ fab ];
+    mainProgram = "cdk";
   };
 }
