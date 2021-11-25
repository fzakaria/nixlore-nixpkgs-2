From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] maintainers/scripts: Document example command
Date: Thu, 25 Nov 2021 22:34:09 +0000
Message-ID: <147424.patch.6c09f1e50f5e@nixpkgs.nixlore.dev>
In-Reply-To: <147424@nixpkgs.nixlore.dev>
References: <147424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147424/commits/6c09f1e50f5ef44162988ad49dba23486cb32cb2
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/check-maintainer-github-handles.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/maintainers/scripts/check-maintainer-github-handles.sh b/maintainers/scripts/check-maintainer-github-handles.sh
index 2c38c7387c82..a5555ca9e909 100755
--- a/maintainers/scripts/check-maintainer-github-handles.sh
+++ b/maintainers/scripts/check-maintainer-github-handles.sh
@@ -62,4 +62,5 @@ nix-instantiate -A lib.maintainers --eval --strict --json \
     | jq -r '.[]|.github|select(.)' \
     | parallel -j5 checkUser
 
+# To check some arbitrary users:
 # parallel -j100 checkUser ::: "eelco" "profpatsch" "Profpatsch" "a"
