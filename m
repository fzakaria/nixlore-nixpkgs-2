From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dockerTools: Fix test
Date: Fri, 22 Oct 2021 14:12:04 +0000
Message-ID: <142573.patch.8ecfaf354341@nixpkgs.nixlore.dev>
In-Reply-To: <142573@nixpkgs.nixlore.dev>
References: <142573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142573/commits/8ecfaf3543413c49f1e938032c7a30ac80ebd05d
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/docker/test-dummy/hello.txt | 1 +
 1 file changed, 1 insertion(+)
 create mode 100644 pkgs/build-support/docker/test-dummy/hello.txt

diff --git a/pkgs/build-support/docker/test-dummy/hello.txt b/pkgs/build-support/docker/test-dummy/hello.txt
new file mode 100644
index 000000000000..495cc9fa8f9c
--- /dev/null
+++ b/pkgs/build-support/docker/test-dummy/hello.txt
@@ -0,0 +1 @@
+Hello there!
