From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] lib/options.nix: remove unused binding
Date: Tue, 27 Sep 2022 02:23:51 +0000
Message-ID: <193132.patch.d29b0096d3a0@nixpkgs.nixlore.dev>
In-Reply-To: <193132@nixpkgs.nixlore.dev>
References: <193132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193132/commits/d29b0096d3a0648e747bf6d11daec622879a107b
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/options.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/lib/options.nix b/lib/options.nix
index dea85f0db04c..40c1af667619 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -8,7 +8,6 @@ let
     concatLists
     concatMap
     concatMapStringsSep
-    elemAt
     filter
     foldl'
     head
