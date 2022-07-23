From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buku: 4.6 -> 4.7
Date: Sat, 23 Jul 2022 04:42:17 +0000
Message-ID: <182536.patch.41558f0227b6@nixpkgs.nixlore.dev>
In-Reply-To: <182536@nixpkgs.nixlore.dev>
References: <182536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182536/commits/41558f0227b6642d6041840e1a4868a911c9aaa9
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://github.com/jarun/buku/releases/tag/v4.7
---
 pkgs/applications/misc/buku/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/buku/default.nix b/pkgs/applications/misc/buku/default.nix
index cd332b391056..6ae97e680e38 100644
--- a/pkgs/applications/misc/buku/default.nix
+++ b/pkgs/applications/misc/buku/default.nix
@@ -37,14 +37,14 @@ let
   ];
 in
 with python3'.pkgs; buildPythonApplication rec {
-  version = "4.6";
+  version = "4.7";
   pname = "buku";
 
   src = fetchFromGitHub {
     owner = "jarun";
     repo = "buku";
     rev = "v${version}";
-    sha256 = "sha256-hr9qiP7SbloigDcs+6KVWu0SOlggMaBr7CCfY8zoJG0=";
+    sha256 = "sha256-7piJK1hz9h6EWiU/q5MAS1PSvHFxnW7rZBKxq+wda1c=";
   };
 
   checkInputs = [
