From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frida-tools: fix eval
Date: Fri, 09 Jun 2023 11:43:20 +0000
Message-ID: <236828.patch.652c71692236@nixpkgs.nixlore.dev>
In-Reply-To: <236828@nixpkgs.nixlore.dev>
References: <236828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236828/commits/652c71692236f4d24a692b43d343fc9ba5ae306a
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/frida-tools/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/frida-tools/default.nix b/pkgs/tools/security/frida-tools/default.nix
index bc970b850d91..c38d4edbb6ab 100644
--- a/pkgs/tools/security/frida-tools/default.nix
+++ b/pkgs/tools/security/frida-tools/default.nix
@@ -11,7 +11,7 @@ python3Packages.buildPythonApplication rec {
 
   propagatedBuildInputs = with python3Packages; [
     pygments
-    prompt_toolkit
+    prompt-toolkit
     colorama
     frida-python
   ];
