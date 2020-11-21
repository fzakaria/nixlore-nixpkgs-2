From: "Timo Kaufmann" <timokau@zoho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: add raskin to the sage team
Date: Sat, 21 Nov 2020 09:36:55 +0000
Message-ID: <104482.patch.e705042600a2@nixpkgs.nixlore.dev>
In-Reply-To: <104482@nixpkgs.nixlore.dev>
References: <104482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104482/commits/e705042600a2a3e91caa7c8588b3b68e8273a0cf
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Meant to do that in b7319d2d35e5f50e777723b3b1c448ad05dc9e9a, but didn't
stage the changes in the actual maintainers list.
---
 maintainers/team-list.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 9f56686e24f2..598393582ab8 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -113,6 +113,7 @@ with lib.maintainers; {
     members = [
       timokau
       omasanori
+      raskin
     ];
     scope = "Maintain SageMath and the dependencies that are likely to break it.";
   };
