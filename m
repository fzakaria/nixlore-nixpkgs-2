From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mautrix-signal: 2021-11-12 -> 2021-12-25, use buildPythonApplication
Date: Mon, 27 Dec 2021 17:17:17 +0000
Message-ID: <152357.patch.d94a381b20c4@nixpkgs.nixlore.dev>
In-Reply-To: <152357@nixpkgs.nixlore.dev>
References: <152357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152357/commits/d94a381b20c4c2bf07d41a988917b36a314aad55
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mautrix-signal/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/mautrix-signal/default.nix b/pkgs/servers/mautrix-signal/default.nix
index 6b11b386421e..6231192c02e9 100644
--- a/pkgs/servers/mautrix-signal/default.nix
+++ b/pkgs/servers/mautrix-signal/default.nix
@@ -1,14 +1,14 @@
 { lib, python3, fetchFromGitHub }:
 
-python3.pkgs.buildPythonPackage rec {
+python3.pkgs.buildPythonApplication rec {
   pname = "mautrix-signal";
-  version = "unstable-2021-11-12";
+  version = "unstable-2021-12-25";
 
   src = fetchFromGitHub {
     owner = "mautrix";
     repo = "signal";
-    rev = "2e57810e964c1701df2e69273c2f8cebbe021464";
-    sha256 = "sha256-xgn01nbY3LR4G1Yk2MgUhq116/wEhG+5vLH6HKqZE+8=";
+    rev = "a0ac8956b84600b69197513aee4ceb4e9ae402dd";
+    sha256 = "sha256-ryIjEHuEX7T+ASLS1oxkYV7E6CNjedForOWC+bo8khg=";
   };
 
   propagatedBuildInputs = with python3.pkgs; [
