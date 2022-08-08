From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] faraday-agent-dispatcher: disable TLS/SSL tests
Date: Mon, 08 Aug 2022 21:54:11 +0000
Message-ID: <185727.patch.6d4b71e6ba82@nixpkgs.nixlore.dev>
In-Reply-To: <185727@nixpkgs.nixlore.dev>
References: <185727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185727/commits/6d4b71e6ba823bfd1ad908c62f4b641d7f9ec066
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/faraday-agent-dispatcher/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/security/faraday-agent-dispatcher/default.nix b/pkgs/tools/security/faraday-agent-dispatcher/default.nix
index af3c3f8347ea..1442bba07fb6 100644
--- a/pkgs/tools/security/faraday-agent-dispatcher/default.nix
+++ b/pkgs/tools/security/faraday-agent-dispatcher/default.nix
@@ -49,6 +49,7 @@ python3.pkgs.buildPythonApplication rec {
 
   disabledTests = [
     "test_execute_agent"
+    "SSL"
   ];
 
   disabledTestPaths = [
