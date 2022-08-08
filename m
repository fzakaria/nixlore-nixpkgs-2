From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] expliot: don't run tests of cmd2 override
Date: Mon, 08 Aug 2022 22:03:28 +0000
Message-ID: <185730.patch.b5a62999aa16@nixpkgs.nixlore.dev>
In-Reply-To: <185730@nixpkgs.nixlore.dev>
References: <185730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185730/commits/b5a62999aa16227194d2f0afd9bf323bee806813
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/expliot/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/security/expliot/default.nix b/pkgs/tools/security/expliot/default.nix
index eb5fd03416f1..4c0318ffa3be 100644
--- a/pkgs/tools/security/expliot/default.nix
+++ b/pkgs/tools/security/expliot/default.nix
@@ -12,6 +12,7 @@ let
           inherit version;
           sha256 = "0qiax309my534drk81lihq9ghngr96qnm40kbmgc9ay4fncqq6kh";
         };
+        doCheck = false;
       });
     };
   };
