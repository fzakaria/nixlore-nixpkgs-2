From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] github-ci/ofborg: progress indicator
Date: Tue, 28 Jul 2020 13:51:03 +0000
Message-ID: <94079.patch.369f7dbc64c3@nixpkgs.nixlore.dev>
In-Reply-To: <94079@nixpkgs.nixlore.dev>
References: <94079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94079/commits/369f7dbc64c37e03530a422476e5416b8a4de161
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/wait-ofborg.yml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/.github/workflows/wait-ofborg.yml b/.github/workflows/wait-ofborg.yml
index 3bfe5bc15a48..0b0b3a6f1ff0 100644
--- a/.github/workflows/wait-ofborg.yml
+++ b/.github/workflows/wait-ofborg.yml
@@ -19,6 +19,7 @@ jobs:
             exit 0
           fi
           sleep 5
+          echo "."
         done
         echo "Timeout!"
         exit 1
