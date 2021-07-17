From: "Jade" <software@lfcode.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/manual: Fix link to contributing guide
Date: Sat, 17 Jul 2021 05:55:20 +0000
Message-ID: <130427.patch.b4820bb9dc62@nixpkgs.nixlore.dev>
In-Reply-To: <130427@nixpkgs.nixlore.dev>
References: <130427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130427/commits/b4820bb9dc623637c352debdf1c195b99e4fbd0d
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/README    | 3 ---
 nixos/doc/manual/README.md | 3 +++
 2 files changed, 3 insertions(+), 3 deletions(-)
 delete mode 100644 nixos/doc/manual/README
 create mode 100644 nixos/doc/manual/README.md

diff --git a/nixos/doc/manual/README b/nixos/doc/manual/README
deleted file mode 100644
index 120c127d7af2..000000000000
--- a/nixos/doc/manual/README
+++ /dev/null
@@ -1,3 +0,0 @@
-Moved to: ./contributing-to-this-manual.xml. Link:
-
-https://nixos.org/manual/nixos/unstable/#chap-contributing
diff --git a/nixos/doc/manual/README.md b/nixos/doc/manual/README.md
new file mode 100644
index 000000000000..bc649761df69
--- /dev/null
+++ b/nixos/doc/manual/README.md
@@ -0,0 +1,3 @@
+[Moved to ./contributing-to-this-manual.chapter.md](./contributing-to-this-manual.chapter.md). Link:
+
+https://nixos.org/manual/nixos/unstable/#chap-contributing
