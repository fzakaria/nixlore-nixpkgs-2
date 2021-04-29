From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/cassandra: add myself as maintainer
Date: Thu, 29 Apr 2021 06:57:48 +0000
Message-ID: <121124.patch.472d3b710d03@nixpkgs.nixlore.dev>
In-Reply-To: <121124@nixpkgs.nixlore.dev>
References: <121124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121124/commits/472d3b710d035a8a14727a87750747627dc6051a
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/cassandra.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/databases/cassandra.nix b/nixos/modules/services/databases/cassandra.nix
index 525b51afa218..9084913e0b2c 100644
--- a/nixos/modules/services/databases/cassandra.nix
+++ b/nixos/modules/services/databases/cassandra.nix
@@ -556,4 +556,6 @@ in
         };
       };
   };
+
+  meta.maintainers = with lib.maintainers; [ roberth ];
 }
