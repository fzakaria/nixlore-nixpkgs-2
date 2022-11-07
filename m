From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert ".github/dependabot.yml: disable"
Date: Mon, 07 Nov 2022 20:29:20 +0000
Message-ID: <200079.patch.6298f5fa1d15@nixpkgs.nixlore.dev>
In-Reply-To: <200079@nixpkgs.nixlore.dev>
References: <200079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200079/commits/6298f5fa1d158851f55e194981c31c6734d655e1
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit a98a34e86a3b9b783c03f26fd3d4c45cc8497985.

https://github.blog/changelog/2022-11-07-dependabot-pull-requests-off-by-default-for-forks/
---
 .github/dependabot.yml | 6 ++++++
 1 file changed, 6 insertions(+)
 create mode 100644 .github/dependabot.yml

diff --git a/.github/dependabot.yml b/.github/dependabot.yml
new file mode 100644
index 000000000000..5ace4600a1f2
--- /dev/null
+++ b/.github/dependabot.yml
@@ -0,0 +1,6 @@
+version: 2
+updates:
+  - package-ecosystem: "github-actions"
+    directory: "/"
+    schedule:
+      interval: "weekly"
