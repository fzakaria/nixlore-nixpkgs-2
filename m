From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] matrix-synapse: Use improved user search
Date: Thu, 22 Dec 2022 15:40:14 +0000
Message-ID: <207283.patch.78555d7540db@nixpkgs.nixlore.dev>
In-Reply-To: <207283@nixpkgs.nixlore.dev>
References: <207283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207283/commits/78555d7540db828a8bbcd708263b6439470a9abe
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

by propagating pyicu, bindings to libicu, that help to deal with
international display names.
---
 pkgs/servers/matrix-synapse/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/matrix-synapse/default.nix b/pkgs/servers/matrix-synapse/default.nix
index 36a967220602..6d4b18ae8772 100644
--- a/pkgs/servers/matrix-synapse/default.nix
+++ b/pkgs/servers/matrix-synapse/default.nix
@@ -65,6 +65,7 @@ buildPythonApplication rec {
     psycopg2
     pyasn1
     pydantic
+    PyICU
     pyjwt
     pymacaroons
     pynacl
