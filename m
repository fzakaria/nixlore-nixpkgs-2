From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nix: patch curl netrc regression
Date: Thu, 09 Jun 2022 00:29:10 +0000
Message-ID: <176974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176974
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream bug https://github.com/curl/curl/issues/8653

Fixes https://github.com/cachix/cachix/issues/406

This is a hack to not trigger stdenv rebuild but fix Nix in the fastest manner.

Following this merge I'll backport to 22.05 and make a stdenv rebuild version for staging-next.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/176974
base-commit: 6c2776e8f276850336f19281ceb7bd8bd9c108c0
