From: "pca006132" <pca006132@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ACME support for systemd credentials
Date: Wed, 14 Dec 2022 04:58:10 +0000
Message-ID: <206020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206020
X-GitHub-Login: pca006132
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Systemd supports [credential](https://systemd.io/CREDENTIALS/) which will place the credential in non-swappable memory, with access restriction, and supports encryption with TPM2 chip. It would be nice if ACME can add some related configurations to allow users to use this functionality. Adding `LoadCredentialEncrypted` or `SetCredentialEncrypted` to `systemd.services.<name>.serviceConfig` should suffice.

### Notify Maintainers
@NixOS/acme

---
GitHub: https://github.com/NixOS/nixpkgs/issues/206020
