From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/31] Add setup description to docs section
Date: Tue, 07 Dec 2021 04:25:09 +0000
Message-ID: <149241.patch.e3b0210556a8@nixpkgs.nixlore.dev>
In-Reply-To: <149241@nixpkgs.nixlore.dev>
References: <149241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149241/commits/e3b0210556a8a11c4cf2b7a616181c32120f774a
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../doc/manual/configuration/luks-file-systems.section.md  | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/doc/manual/configuration/luks-file-systems.section.md b/nixos/doc/manual/configuration/luks-file-systems.section.md
index b5d0407d1659..95671584b54d 100644
--- a/nixos/doc/manual/configuration/luks-file-systems.section.md
+++ b/nixos/doc/manual/configuration/luks-file-systems.section.md
@@ -75,3 +75,10 @@ as [Trezor](https://trezor.io/).
 ```nix
 boot.initrd.luks.devices."/dev/sda2".fido2.passwordLess = true;
 ```
+
+With a passwordless setup described above, you can enable `askForPin` if your
+device requires asking for a PIN, such as [Yubikey](https://www.yubico.com/).
+
+```nix
+boot.initrd.luks.devices."/dev/sda2".fido2.askForPin = true;
+```
