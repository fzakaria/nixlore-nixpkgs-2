From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] stdenv: handle `env` gracefully
Date: Tue, 13 Dec 2022 17:29:47 +0000
Message-ID: <205944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205944
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Derivations not using `__structuredAttrs` should not attempt to set environment variables from `env`.

Derivations using `__structuredAttrs` should fail if `env` is not exportable.

See https://github.com/NixOS/nixpkgs/pull/175649#issuecomment-1347847767

---
GitHub: https://github.com/NixOS/nixpkgs/pull/205944
base-commit: d6038881b8977fd6dd0a789385749ec3b5add361
