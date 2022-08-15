From: "Luis-Hebendanz" <luis.nixos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Change nuke nondeterminism
Date: Mon, 15 Aug 2022 19:30:02 +0000
Message-ID: <186839.patch.6b8f6b33b2a9@nixpkgs.nixlore.dev>
In-Reply-To: <186839@nixpkgs.nixlore.dev>
References: <186839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186839/commits/6b8f6b33b2a9c0d482d0b05176a10825b6c36502
X-GitHub-Login: Qubasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/flutter/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/build-support/flutter/default.nix b/pkgs/build-support/flutter/default.nix
index 4fce922128da..2631014f0745 100644
--- a/pkgs/build-support/flutter/default.nix
+++ b/pkgs/build-support/flutter/default.nix
@@ -107,7 +107,6 @@ let
           }
 
           # nuke nondeterminism
-          nuke-refs
 
           # clientId is random
           remove_line_matching "$RES/.flutter" clientId
