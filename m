From: "Tretboot" <37165913+Tretboot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Create autoexec.bat
Date: Fri, 22 Jan 2021 00:46:58 +0000
Message-ID: <110423.patch.bbe6ca4938d7@nixpkgs.nixlore.dev>
In-Reply-To: <110423@nixpkgs.nixlore.dev>
References: <110423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110423/commits/bbe6ca4938d7bacbe5265f673f34204f444821b8
X-GitHub-Login: Tretboot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 autoexec.bat | 4 ++++
 1 file changed, 4 insertions(+)
 create mode 100644 autoexec.bat

diff --git a/autoexec.bat b/autoexec.bat
new file mode 100644
index 000000000000..aad8c2504a38
--- /dev/null
+++ b/autoexec.bat
@@ -0,0 +1,4 @@
+Set OS NixOS
+Echo off
+load "NixOs",8,1
+Run
