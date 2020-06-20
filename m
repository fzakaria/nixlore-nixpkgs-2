From: "Yegor Timoshenko" <yegortimoshenko@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] CODEWONERS: init
Date: Sat, 20 Jun 2020 11:10:47 +0000
Message-ID: <91160.patch.571bea15a4fb@nixpkgs.nixlore.dev>
In-Reply-To: <91160@nixpkgs.nixlore.dev>
References: <91160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91160/commits/571bea15a4fbc8a89990a3dfe0156c21713505ad
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 CODEOWNERS                       | 1 +
 lenovo/thinkpad/x250/default.nix | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 CODEOWNERS

diff --git a/CODEOWNERS b/CODEOWNERS
new file mode 100644
index 000000000000..436b94766fc5
--- /dev/null
+++ b/CODEOWNERS
@@ -0,0 +1 @@
+lenovo/thinkpad/x250 @Mic92
diff --git a/lenovo/thinkpad/x250/default.nix b/lenovo/thinkpad/x250/default.nix
index 36a1a8e6036c..c88fa787e1c4 100644
--- a/lenovo/thinkpad/x250/default.nix
+++ b/lenovo/thinkpad/x250/default.nix
@@ -10,6 +10,4 @@
   # However it requires to set a different `sensor` for this hardware, since there is no /proc/acpi/ibm/thermal
   # Regulation also works fine without thinkfan daemon though.
   services.thinkfan.enable = lib.mkOverride 900 false;
-
-  # maintainers: Mic92
 }
