From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Postgresql isn't built with PAM, LDAP, mDNS support
Date: Sun, 16 Jul 2023 01:12:24 +0000
Message-ID: <243755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243755
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These flags should be included in configureFlags:

- `--with-pam`
- `--with-ldap`
- `--with-bonjour`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/243755
