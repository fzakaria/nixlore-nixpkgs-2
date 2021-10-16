From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] fetch-kde-qt.sh: print output file on success TODO rebase fixup 753f8f64c
Date: Sat, 16 Oct 2021 14:45:13 +0000
Message-ID: <141883.patch.f6fef4b5b6e2@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883/commits/f6fef4b5b6e23ccf4e3ed06ef7d8991e057c15df
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/fetch-kde-qt.sh | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/maintainers/scripts/fetch-kde-qt.sh b/maintainers/scripts/fetch-kde-qt.sh
index a1b24379fd68..1f66e9ec0a23 100755
--- a/maintainers/scripts/fetch-kde-qt.sh
+++ b/maintainers/scripts/fetch-kde-qt.sh
@@ -64,6 +64,8 @@ done
 
 echo "}" >>"$SRCS"
 
+echo "done $SRCS"
+
 popd >/dev/null
 rm -fr $tmp >/dev/null
 
