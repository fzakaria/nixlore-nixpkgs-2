From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/python-modules/google-auth/default.nix
Date: Wed, 06 Jul 2022 03:02:24 +0000
Message-ID: <180301.patch.75d5aba6a579@nixpkgs.nixlore.dev>
In-Reply-To: <180301@nixpkgs.nixlore.dev>
References: <180301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180301/commits/75d5aba6a57982c42f8be49485014ea8b0e4cd37
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/google-auth/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/google-auth/default.nix b/pkgs/development/python-modules/google-auth/default.nix
index 225d0cca31a2..d228e40e1a00 100644
--- a/pkgs/development/python-modules/google-auth/default.nix
+++ b/pkgs/development/python-modules/google-auth/default.nix
@@ -48,8 +48,8 @@ buildPythonPackage rec {
     "google.oauth2"
   ];
 
-  # Disable tests related to pyopenssl
   disabledTestPaths = [
+    # Disable tests related to pyopenssl
     "tests/transport/test__mtls_helper.py"
     "tests/transport/test_requests.py"
     "tests/transport/test_urllib3.py"
