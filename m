From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] treewide: add treefmt and enable nixpkgs-fmt
Date: Sat, 20 Nov 2021 20:36:14 +0000
Message-ID: <146798.patch.0dad11d72ee9@nixpkgs.nixlore.dev>
In-Reply-To: <146798@nixpkgs.nixlore.dev>
References: <146798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146798/commits/0dad11d72ee9f521c29979c216ad8965308ddf34
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 treefmt.toml | 6 ++++++
 1 file changed, 6 insertions(+)
 create mode 100644 treefmt.toml

diff --git a/treefmt.toml b/treefmt.toml
new file mode 100644
index 000000000000..ca34f4486154
--- /dev/null
+++ b/treefmt.toml
@@ -0,0 +1,6 @@
+[formatter.nix]
+command = "nixpkgs-fmt"
+includes = ["*.nix"]
+excludes = [
+  "pkgs/development/r-modules/*.nix"
+]
