From: "andreoss" <andreoss@sdf.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] adoptopenjdk-bin: write new line according to .editorconfig
Date: Mon, 08 Mar 2021 18:18:00 +0000
Message-ID: <115434.patch.8c025ae92f51@nixpkgs.nixlore.dev>
In-Reply-To: <115434@nixpkgs.nixlore.dev>
References: <115434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115434/commits/8c025ae92f516699b76f529884e4f0920418a6c5
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/adoptopenjdk-bin/generate-sources.py | 1 +
 pkgs/development/compilers/adoptopenjdk-bin/sources.json        | 2 +-
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/adoptopenjdk-bin/generate-sources.py b/pkgs/development/compilers/adoptopenjdk-bin/generate-sources.py
index 63b807bd8005..b39090b16707 100755
--- a/pkgs/development/compilers/adoptopenjdk-bin/generate-sources.py
+++ b/pkgs/development/compilers/adoptopenjdk-bin/generate-sources.py
@@ -63,3 +63,4 @@ for release in releases:
 
 with open("sources.json", "w") as f:
     json.dump(out, f, indent=2, sort_keys=True)
+    f.write('\n')
diff --git a/pkgs/development/compilers/adoptopenjdk-bin/sources.json b/pkgs/development/compilers/adoptopenjdk-bin/sources.json
index 87ca2b767d33..36d1f62123c8 100644
--- a/pkgs/development/compilers/adoptopenjdk-bin/sources.json
+++ b/pkgs/development/compilers/adoptopenjdk-bin/sources.json
@@ -673,4 +673,4 @@
       }
     }
   }
-}
\ No newline at end of file
+}
