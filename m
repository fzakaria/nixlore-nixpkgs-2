From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] androidenv: document update procedure
Date: Wed, 20 Apr 2022 18:46:09 +0000
Message-ID: <169468.patch.e48ca2fa569b@nixpkgs.nixlore.dev>
In-Reply-To: <169468@nixpkgs.nixlore.dev>
References: <169468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169468/commits/e48ca2fa569b92ba3e196bf0b015bb5e342cc508
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/mobile/androidenv/README.md | 6 ++++++
 1 file changed, 6 insertions(+)
 create mode 100644 pkgs/development/mobile/androidenv/README.md

diff --git a/pkgs/development/mobile/androidenv/README.md b/pkgs/development/mobile/androidenv/README.md
new file mode 100644
index 000000000000..159265abb480
--- /dev/null
+++ b/pkgs/development/mobile/androidenv/README.md
@@ -0,0 +1,6 @@
+# How to update
+
+1. `./fetchrepo.sh`
+2. `./mkrepo.sh`
+3. Check the `repo.json` diff for new stable versions of `tools`, `platform-tools`, `build-tools`, `emulator` and/or `ndk`
+4. Update the relevant argument defaults in `compose-android-packages.nix`
