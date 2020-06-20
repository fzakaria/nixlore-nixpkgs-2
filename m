From: "Fedor Logachev" <not.fl3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] default.nix, fix for nix-env -qa
Date: Sat, 20 Jun 2020 11:11:11 +0000
Message-ID: <91160.patch.ad35d1cd809f@nixpkgs.nixlore.dev>
In-Reply-To: <91160@nixpkgs.nixlore.dev>
References: <91160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91160/commits/ad35d1cd809f31aa4b75287ec7ddeb1c7b33bbb5
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 default.nix | 1 +
 1 file changed, 1 insertion(+)
 create mode 100644 default.nix

diff --git a/default.nix b/default.nix
new file mode 100644
index 000000000000..c157af788ee8
--- /dev/null
+++ b/default.nix
@@ -0,0 +1 @@
+{ ... }: {}
