From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: mastodon
Date: Tue, 28 Mar 2023 08:59:24 +0000
Message-ID: <223534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223534
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build mastodon

### Build log

https://hydra.nixos.org/log/xx1wqfjx6avcwc70xinxz2712s6h3k1s-mastodon-modules-4.1.1.drv

### Additional context

One of the dependencies of mastodon isn't built correctly since https://github.com/NixOS/nixpkgs/pull/218114 (more specifically, the rubygems bump included in that PR). See https://github.com/Gargron/blurhash/pull/19 for more context. It was fixed in version 0.1.7 of the blurhash gem, but the current mastodon version still uses 0.1.6.

### Notify maintainers

@marsam @ghuntley @Izorkin @erictapen

---
GitHub: https://github.com/NixOS/nixpkgs/issues/223534
