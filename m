From: "yuu" <yuu@tutamail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitignore: add outputs/ and source/
Date: Wed, 17 Nov 2021 17:46:57 +0000
Message-ID: <146410.patch.b3b25bf6020c@nixpkgs.nixlore.dev>
In-Reply-To: <146410@nixpkgs.nixlore.dev>
References: <146410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146410/commits/b3b25bf6020c9bf2d48c91070228e707264d6ffb
X-GitHub-Login: yuuyins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In nix develop, When running unpackPhase, and installPhase in nixpkgs,
the directories outputs/ and source/ are created.
---
 .gitignore | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/.gitignore b/.gitignore
index 1a41704c9be3..0e7cb19f2d19 100644
--- a/.gitignore
+++ b/.gitignore
@@ -3,8 +3,10 @@
 .*.swp
 .*.swo
 .idea/
+outputs/
 result
 result-*
+source/
 /doc/NEWS.html
 /doc/NEWS.txt
 /doc/manual.html
