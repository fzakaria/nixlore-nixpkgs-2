From: "John Soo" <john@consumable.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] datadog-agent: Add process to default integrations.
Date: Sun, 29 Aug 2021 18:10:47 +0000
Message-ID: <136109.patch.cdae1d60d154@nixpkgs.nixlore.dev>
In-Reply-To: <136109@nixpkgs.nixlore.dev>
References: <136109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136109/commits/cdae1d60d15491a9fbac877ddff67dfe6d6f1b84
X-GitHub-Login: john-consumable
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/dd-agent/integrations-core.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/networking/dd-agent/integrations-core.nix b/pkgs/tools/networking/dd-agent/integrations-core.nix
index e92527a466f7..d7dbb65b4f58 100644
--- a/pkgs/tools/networking/dd-agent/integrations-core.nix
+++ b/pkgs/tools/networking/dd-agent/integrations-core.nix
@@ -76,6 +76,7 @@ let
     network  = (ps: [ ps.psutil ]);
     nginx    = (ps: []);
     postgres = (ps: with ps; [ pg8000 psycopg2 ]);
+    process  = (ps: []);
   };
 
   # All integrations (default + extra):
