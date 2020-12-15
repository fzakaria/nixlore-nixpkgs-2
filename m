From: "teburd" <teburd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Remove wrapper scripts from musl causing a glibc dependency
Date: Tue, 15 Dec 2020 03:03:43 +0000
Message-ID: <106940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106940
X-GitHub-Login: teburd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Requiring bash here meant requiring glibc

No one wants glibc with their musl

---
GitHub: https://github.com/NixOS/nixpkgs/pull/106940
base-commit: 46e2a315adebe1b67dfcf83769e9597efc2ccf4d
