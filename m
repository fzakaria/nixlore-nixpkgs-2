From: "V" <v@anomalous.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] bcc: 0.20.0 -> 0.22.0
Date: Fri, 08 Oct 2021 05:58:25 +0000
Message-ID: <140930.patch.d9e0794c87e3@nixpkgs.nixlore.dev>
In-Reply-To: <140930@nixpkgs.nixlore.dev>
References: <140930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140930/commits/d9e0794c87e32c8774fff78e5a4393ef0985c8e5
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/bcc/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/bcc/default.nix b/pkgs/os-specific/linux/bcc/default.nix
index 221f38faa879..303308d25d51 100644
--- a/pkgs/os-specific/linux/bcc/default.nix
+++ b/pkgs/os-specific/linux/bcc/default.nix
@@ -6,7 +6,7 @@
 
 python.pkgs.buildPythonApplication rec {
   pname = "bcc";
-  version = "0.20.0";
+  version = "0.22.0";
 
   disabled = !stdenv.isLinux;
 
@@ -14,8 +14,9 @@ python.pkgs.buildPythonApplication rec {
     owner = "iovisor";
     repo = "bcc";
     rev = "v${version}";
-    sha256 = "1xnpz2zv445dp5h0160drv6xlvrnwfj23ngc4dp3clcd59jh1baq";
+    sha256 = "1rlz3h0zm5y395wdwdhvlxzxgki6422n5qcm8xib4qqmpcdskfr2";
   };
+
   format = "other";
 
   buildInputs = with llvmPackages; [
