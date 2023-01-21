From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/43] postgresqlTestHook: adapt comment to nativeCheckInputs
Date: Sat, 21 Jan 2023 16:25:19 +0000
Message-ID: <211960.patch.25193e2732e1@nixpkgs.nixlore.dev>
In-Reply-To: <211960@nixpkgs.nixlore.dev>
References: <211960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211960/commits/25193e2732e178f701f517ca15ff802f03b29933
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../setup-hooks/postgresql-test-hook/postgresql-test-hook.sh    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/setup-hooks/postgresql-test-hook/postgresql-test-hook.sh b/pkgs/build-support/setup-hooks/postgresql-test-hook/postgresql-test-hook.sh
index 041a3f565332..cfc9bd2f83d6 100644
--- a/pkgs/build-support/setup-hooks/postgresql-test-hook/postgresql-test-hook.sh
+++ b/pkgs/build-support/setup-hooks/postgresql-test-hook/postgresql-test-hook.sh
@@ -50,7 +50,7 @@ EOF
   fi
 
   if ! type initdb >/dev/null; then
-    echo >&2 'initdb not found. Did you add postgresql to the checkInputs?'
+    echo >&2 'initdb not found. Did you add postgresql to the nativeCheckInputs?'
     false
   fi
   header 'initializing postgresql'
