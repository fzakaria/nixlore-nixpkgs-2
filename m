From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_openssh:_don=E2=80=99t_include_fido2_on_musl?=
Date: Thu, 25 Jun 2020 07:45:43 +0000
Message-ID: <91470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91470
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libselinux pulls in openssh transitively, so can’t use fido here

Fixes #89246

(cherry picked from commit 59616b291d60886606ca300c20107722f284cdf7)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/91470
base-commit: f8248ab6d9e69ea9c07950d73d48807ec595e923
