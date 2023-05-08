From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: perlPackages.TextWrapI18N on *-darwin
Date: Mon, 08 May 2023 22:34:30 +0000
Message-ID: <230776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230776
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build perlPackages.TextWrapI18N

### Additional context

TextWrapI18n depends on glibc for the `locale` binary. glibc is not supported on *-darwin.

Darwin has its locale binary in the impure /usr/bin/locale. On darwin the TextWrapI18n package should probably use that instead of patching in glibc.

### Notify maintainers

@NixOS/darwin-maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/issues/230776
