From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers/mdize-module: Add known limitations
Date: Tue, 28 Jun 2022 20:19:53 +0000
Message-ID: <179483.patch.20f5ebdd3cec@nixpkgs.nixlore.dev>
In-Reply-To: <179483@nixpkgs.nixlore.dev>
References: <179483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179483/commits/20f5ebdd3cec7df91fc4e9805a7d002d0f7fc0ae
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/mdize-module.sh | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/maintainers/scripts/mdize-module.sh b/maintainers/scripts/mdize-module.sh
index c28710840e18..e2d2e5467aa9 100755
--- a/maintainers/scripts/mdize-module.sh
+++ b/maintainers/scripts/mdize-module.sh
@@ -16,6 +16,10 @@ metacharacters, incorrect unescaping of XML entities—and the list goes on.
 
 Always review the generated changes!
 
+Some known limitations:
+  - Does not transform literalDocBook items
+  - Replacements can occur in non-option code, such as string literals
+
 
 EOF
 
