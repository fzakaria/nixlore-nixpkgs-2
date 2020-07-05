From: "Justinas Stankevicius" <justinas@justinas.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] change print back to eprint
Date: Sun, 05 Jul 2020 19:57:32 +0000
Message-ID: <92369.patch.2bab7aa2bfb8@nixpkgs.nixlore.dev>
In-Reply-To: <92369@nixpkgs.nixlore.dev>
References: <92369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92369/commits/2bab7aa2bfb8baca122b9e4b562a58068ca5d148
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/test-driver.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
index f80d6a2280ce..7b8d5803aa5a 100644
--- a/nixos/lib/test-driver/test-driver.py
+++ b/nixos/lib/test-driver/test-driver.py
@@ -893,7 +893,7 @@ def run_tests() -> None:
             try:
                 exec(tests, globals())
             except Exception as e:
-                print("error: ")
+                eprint("error: ")
                 traceback.print_exc()
                 sys.exit(1)
     else:
