From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] modules: Document that extendModules is also a module argument
Date: Mon, 22 Nov 2021 13:46:32 +0000
Message-ID: <147000.patch.426ab31fdeb8@nixpkgs.nixlore.dev>
In-Reply-To: <147000@nixpkgs.nixlore.dev>
References: <147000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147000/commits/426ab31fdeb828886c22ec0e561eca2b90b84b94
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/lib/modules.nix b/lib/modules.nix
index 92ddc8c5bc70..b381487f68e3 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -74,6 +74,8 @@ rec {
             override existing configuration fundamentally requires a new
             fixpoint to be constructed.
 
+            This is also available as a module argument.
+
       ‘_module’: A portion of the configuration tree which is elided from
             ‘config’. It contains some values that are mostly internal to the
             module system implementation.
