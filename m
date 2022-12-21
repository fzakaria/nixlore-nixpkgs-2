From: "mcmarkj" <mark.mcwhirter@glean.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] github-runner: 2.300.0 -> 2.300.2
Date: Wed, 21 Dec 2022 10:59:11 +0000
Message-ID: <207089.patch.154f31a39a1b@nixpkgs.nixlore.dev>
In-Reply-To: <207089@nixpkgs.nixlore.dev>
References: <207089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207089/commits/154f31a39a1b7f6608242dc6b85b8cc10e07f032
X-GitHub-Login: mcmarkj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/continuous-integration/github-runner/default.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/continuous-integration/github-runner/default.nix b/pkgs/development/tools/continuous-integration/github-runner/default.nix
index ba03da0a8520..6527f2311de3 100644
--- a/pkgs/development/tools/continuous-integration/github-runner/default.nix
+++ b/pkgs/development/tools/continuous-integration/github-runner/default.nix
@@ -45,13 +45,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "github-runner";
-  version = "2.300.0";
+  version = "2.300.2";
 
   src = fetchFromGitHub {
     owner = "actions";
     repo = "runner";
     rev = "v${version}";
-    hash = "sha256-pEBudX285qMz0W8Sog0ph2CA5UclBItQ+ixaBi6dl8I=";
+    hash = "sha256-4TCClrCCHMVtbGAlxmAhZt63nQlMxkaLLZ9EOgurSMA=";
   };
 
   nativeBuildInputs = [
