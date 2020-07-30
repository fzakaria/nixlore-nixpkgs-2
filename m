From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] .github/workflows/editorconfig.yml: update
Date: Thu, 30 Jul 2020 22:38:53 +0000
Message-ID: <94265.patch.b4716cf8674b@nixpkgs.nixlore.dev>
In-Reply-To: <94265@nixpkgs.nixlore.dev>
References: <94265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94265/commits/b4716cf8674bbacd39b4f05b52c8d41b9cd2cf8e
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/editorconfig.yml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.github/workflows/editorconfig.yml b/.github/workflows/editorconfig.yml
index 70959b42aa16..c10a0898e1cc 100644
--- a/.github/workflows/editorconfig.yml
+++ b/.github/workflows/editorconfig.yml
@@ -13,7 +13,7 @@ jobs:
     - uses: technote-space/get-diff-action@v2.0.2
     - name: editorconfig check
       env:
-        VERSION: "2.0.4"
+        VERSION: "2.1.0"
         OS: "linux"
         ARCH: "amd64"
       run: |
