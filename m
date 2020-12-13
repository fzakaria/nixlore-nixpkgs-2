From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] archivy: relax watchdog dependency
Date: Sun, 13 Dec 2020 10:33:50 +0000
Message-ID: <106813.patch.0f6ae5eec81d@nixpkgs.nixlore.dev>
In-Reply-To: <106813@nixpkgs.nixlore.dev>
References: <106813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106813/commits/0f6ae5eec81dea7f18a183b6678518eb0eed5f17
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/archivy/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/archivy/default.nix b/pkgs/applications/misc/archivy/default.nix
index 09779f8876f8..9d256183f46c 100644
--- a/pkgs/applications/misc/archivy/default.nix
+++ b/pkgs/applications/misc/archivy/default.nix
@@ -22,6 +22,7 @@ python3.pkgs.buildPythonApplication rec {
       --replace 'WTForms ==' 'WTForms >=' \
       --replace 'python_dotenv ==' 'python_dotenv >=' \
       --replace 'attrs == 20.2.0' 'attrs' \
+      --replace 'watchdog == 0.10.3' 'watchdog' \
       --replace 'python_frontmatter == 0.5.0' 'python_frontmatter' \
       --replace 'requests ==' 'requests >='
   '';
