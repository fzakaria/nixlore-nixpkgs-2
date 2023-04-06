From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] evince: disable dvi support if cross-compiling
Date: Thu, 06 Apr 2023 02:37:59 +0000
Message-ID: <224930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224930
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only thing preventing cross compilation of evince is the fact
that one of its dependencies (texlive) cannot be cross-compiled.

Let's just omit DVI support in that scenario, rather than fail to
build completely.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/224930
base-commit: 0e4477c9137032b7c195dbc280bed02b8e5ec54a
