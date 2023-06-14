From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buildNimPackage: refactor to use overlay-style overrideAttrs
Date: Wed, 14 Jun 2023 10:50:37 +0000
Message-ID: <237727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237727
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Make buildNimPackage cleaner and more efficient. Also encourage the use of a "buildNimPackage (finalAttrs: {…})" pattern.

This should be a zero-rebuild refactor!

###### Things done

- Build nitter, ttop
- Update documentation

---
GitHub: https://github.com/NixOS/nixpkgs/pull/237727
base-commit: d7ac3423d321b8b145ccdd1aed9dfdb280f5e391
