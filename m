From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] lib/modules: grammar fix in error msg
Date: Fri, 23 Jul 2021 09:23:02 +0000
Message-ID: <131205.patch.b96101a35f5c@nixpkgs.nixlore.dev>
In-Reply-To: <131205@nixpkgs.nixlore.dev>
References: <131205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131205/commits/b96101a35f5cd0bd348449b245244732df3ee545
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 51e12f0659c9..46ae3f136310 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -170,7 +170,7 @@ rec {
                     then throw ''
                       ${baseMsg}
 
-                      It seems as you're trying to declare an option by placing it into `config' rather than `options'!
+                      It seems as if you're trying to declare an option by placing it into `config' rather than `options'!
                     ''
                   else
                     throw ''
