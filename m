From: "Trevor Lee" <trevor@momenti.tv>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Disable setuphook
Date: Tue, 28 Sep 2021 07:04:19 +0000
Message-ID: <139703.patch.4e31e90cfec3@nixpkgs.nixlore.dev>
In-Reply-To: <139703@nixpkgs.nixlore.dev>
References: <139703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139703/commits/4e31e90cfec3dcdd624742094aee3b9067450bf4
X-GitHub-Login: jechol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/elixir/setup-hook.sh | 2 +-
 pkgs/development/interpreters/erlang/setup-hook.sh | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/elixir/setup-hook.sh b/pkgs/development/interpreters/elixir/setup-hook.sh
index 501eca3cf02a..d97818e7bc06 100644
--- a/pkgs/development/interpreters/elixir/setup-hook.sh
+++ b/pkgs/development/interpreters/elixir/setup-hook.sh
@@ -2,4 +2,4 @@ addErlLibPath() {
     addToSearchPath ERL_LIBS $1/lib/elixir/lib
 }
 
-addEnvHooks "$hostOffset" addErlLibPath
+# addEnvHooks "$hostOffset" addErlLibPath
diff --git a/pkgs/development/interpreters/erlang/setup-hook.sh b/pkgs/development/interpreters/erlang/setup-hook.sh
index 3962d154ba9f..f7e4169b66c6 100644
--- a/pkgs/development/interpreters/erlang/setup-hook.sh
+++ b/pkgs/development/interpreters/erlang/setup-hook.sh
@@ -2,4 +2,4 @@ addErlangLibPath() {
     addToSearchPath ERL_LIBS $1/lib/erlang/lib
 }
 
-addEnvHooks "$hostOffset" addErlangLibPath
+# addEnvHooks "$hostOffset" addErlangLibPath
