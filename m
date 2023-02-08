From: "Matthieu Coudron" <mcoudron@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] updated release notes
Date: Wed, 08 Feb 2023 22:53:09 +0000
Message-ID: <215397.patch.7b7ab348b1fa@nixpkgs.nixlore.dev>
In-Reply-To: <215397@nixpkgs.nixlore.dev>
References: <215397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215397/commits/7b7ab348b1fae00e58717e95c92d2f9ba097a667
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2305.section.md | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
index 305458c66546..c50f172a274d 100644
--- a/nixos/doc/manual/release-notes/rl-2305.section.md
+++ b/nixos/doc/manual/release-notes/rl-2305.section.md
@@ -129,6 +129,9 @@ In addition to numerous new and upgraded packages, this release has the followin
 - The module `usbmuxd` now has the ability to change the package used by the daemon. In case you're experiencing issues with `usbmuxd` you can try an alternative program like `usbmuxd2`. Available as [services.usbmuxd.package](#opt-services.usbmuxd.package)
 
 - A few openssh options have been moved from extraConfig to the new freeform option `settings` and renamed as follows:
+  - `services.openssh.authorizedKeysFile` to `services.openssh.settings.AuthorizedKeysFile`
+  - `services.openssh.authorizedKeysCommand` to `services.openssh.settings.AuthorizedKeysCommand`
+  - `services.openssh.authorizedKeysCommandUser` to `services.openssh.settings.AuthorizedKeysCommandUser`
   - `services.openssh.forwardX11` to `services.openssh.settings.X11Forwarding`
   - `services.openssh.kbdInteractiveAuthentication` -> `services.openssh.settings.KbdInteractiveAuthentication`
   - `services.openssh.passwordAuthentication` to `services.openssh.settings.PasswordAuthentication`
