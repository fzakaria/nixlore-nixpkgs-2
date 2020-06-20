From: "Yegor Timoshenko" <yegortimoshenko@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] CONTRIBUTING.org -> CONTRIBUTING.md
Date: Sat, 20 Jun 2020 11:12:00 +0000
Message-ID: <91160.patch.231323f697df@nixpkgs.nixlore.dev>
In-Reply-To: <91160@nixpkgs.nixlore.dev>
References: <91160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91160/commits/231323f697dfd817e632147dca73efdaa9ae0d92
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 CONTRIBUTING.md  | 6 ++++++
 CONTRIBUTING.org | 6 ------
 2 files changed, 6 insertions(+), 6 deletions(-)
 create mode 100644 CONTRIBUTING.md
 delete mode 100644 CONTRIBUTING.org

diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
new file mode 100644
index 000000000000..fc6ed8a8dd4a
--- /dev/null
+++ b/CONTRIBUTING.md
@@ -0,0 +1,6 @@
+Profiles should favor usability and stability, so performance hacks should be
+activated by an additional NixOS option or conservative and performance configs
+can be declared in separate profiles.
+
+Because profiles can only be tested with the appropriate hardware, quality
+assurance is up to *you*.
diff --git a/CONTRIBUTING.org b/CONTRIBUTING.org
deleted file mode 100644
index fc6ed8a8dd4a..000000000000
--- a/CONTRIBUTING.org
+++ /dev/null
@@ -1,6 +0,0 @@
-Profiles should favor usability and stability, so performance hacks should be
-activated by an additional NixOS option or conservative and performance configs
-can be declared in separate profiles.
-
-Because profiles can only be tested with the appropriate hardware, quality
-assurance is up to *you*.
