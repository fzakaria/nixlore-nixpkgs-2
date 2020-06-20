From: "Yegor Timoshenko" <yegortimoshenko@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] pcengines/apu: init
Date: Sat, 20 Jun 2020 11:11:13 +0000
Message-ID: <91160.patch.b47ca3e37766@nixpkgs.nixlore.dev>
In-Reply-To: <91160@nixpkgs.nixlore.dev>
References: <91160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91160/commits/b47ca3e37766646b54a371c67c93d54e3e01cb06
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pcengines/apu/default.nix | 3 +++
 1 file changed, 3 insertions(+)
 create mode 100644 pcengines/apu/default.nix

diff --git a/pcengines/apu/default.nix b/pcengines/apu/default.nix
new file mode 100644
index 000000000000..f59f35a25426
--- /dev/null
+++ b/pcengines/apu/default.nix
@@ -0,0 +1,3 @@
+{
+  boot.kernelParams = [ "console=ttyS0,115200n8" ];
+}
