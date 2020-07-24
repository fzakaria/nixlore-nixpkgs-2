From: "Adrian Gierakowski" <agierakowski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] writers.makeScriptWriter: fix typo in comment
Date: Fri, 24 Jul 2020 10:10:36 +0000
Message-ID: <93757.patch.194985b9bbd0@nixpkgs.nixlore.dev>
In-Reply-To: <93757@nixpkgs.nixlore.dev>
References: <93757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93757/commits/194985b9bbd09e9a58506dc935aa2c0109263ade
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/writers/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/writers/default.nix b/pkgs/build-support/writers/default.nix
index f4aad212a90c..90d0e5c98be0 100644
--- a/pkgs/build-support/writers/default.nix
+++ b/pkgs/build-support/writers/default.nix
@@ -29,7 +29,7 @@ rec {
       then
         wrapperInterpreter=$(head -1 "$interpreter" | tail -c+3)
         # This should work as long as wrapperInterpreter is a shell, which is
-        # the for programs wrapped with makeWrapper, like
+        # the case for programs wrapped with makeWrapper, like
         # python3.withPackages etc.
         interpreterLine="$wrapperInterpreter $interpreter"
       else
