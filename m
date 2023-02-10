From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-synapse: remove pyjwt dependency
Date: Fri, 10 Feb 2023 03:04:23 +0000
Message-ID: <215620.patch.b7eaeda41922@nixpkgs.nixlore.dev>
In-Reply-To: <215620@nixpkgs.nixlore.dev>
References: <215620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215620/commits/b7eaeda41922b50076f2c84589211990946cb53a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream removed it in https://github.com/matrix-org/synapse/pull/13011.
---
 pkgs/servers/matrix-synapse/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/servers/matrix-synapse/default.nix b/pkgs/servers/matrix-synapse/default.nix
index 0c42373dd288..55d6bd68135f 100644
--- a/pkgs/servers/matrix-synapse/default.nix
+++ b/pkgs/servers/matrix-synapse/default.nix
@@ -67,7 +67,6 @@ buildPythonApplication rec {
     pyasn1
     pydantic
     pyicu
-    pyjwt
     pymacaroons
     pynacl
     pyopenssl
