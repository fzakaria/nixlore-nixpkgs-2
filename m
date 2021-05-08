From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/16] nixosTests.custom-ca: lint
Date: Sat, 08 May 2021 15:08:14 +0000
Message-ID: <122201.patch.b782440a6287@nixpkgs.nixlore.dev>
In-Reply-To: <122201@nixpkgs.nixlore.dev>
References: <122201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122201/commits/b782440a62879f1ea9cfe3b9be4475de924c9a51
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/custom-ca.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/custom-ca.nix b/nixos/tests/custom-ca.nix
index 31909188d3a7..7ce1101911db 100644
--- a/nixos/tests/custom-ca.nix
+++ b/nixos/tests/custom-ca.nix
@@ -112,6 +112,7 @@ in
     };
 
   testScript = ''
+    from typing import Tuple
     def execute_as(user: str, cmd: str) -> Tuple[int, str]:
         """
         Run a shell command as a specific user.
