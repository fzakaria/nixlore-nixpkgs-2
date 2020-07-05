From: "alinnow" <alinnow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add option for pam_fscrypt
Date: Sun, 05 Jul 2020 17:08:12 +0000
Message-ID: <92352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92352
X-GitHub-Login: alinnow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to use `fscrypt` to encrypt my home directory. `fscrypt` is already packaged (as `fscrypt-experimental`, for some reason)

What's missing is the PAM setup ([upstream documentation](https://github.com/google/fscrypt#enabling-the-pam-module-on-other-linux-distros)). Given that `security.pam.enableEcryptfs` exists for EcryptFS, I would like to request support for `pam_fscrypt` via the `security.pam.enableFscrypt` option, or something similar. 

## Motivation
I am aware that EcryptFS is available, to achieve the same goals, however it seems to be considered deprecated by other distributions ([1](https://ubuntu.com/server/docs/security-ecryptfs), [2](https://access.redhat.com/documentation/en-us/red_hat_enterprise_linux/6/html/6.9_technical_notes/chap-red_hat_enterprise_linux-6.9_technical_notes-deprecated_functionality)) and has some [limitations](https://wiki.archlinux.org/index.php/ECryptfs#Deficiencies) which I am not comfortable with.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/92352
