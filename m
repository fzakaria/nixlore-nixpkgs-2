From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] elfutils: 0.182 -> 0.185
Date: Thu, 23 Sep 2021 16:47:18 +0000
Message-ID: <139196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139196
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While at it:
- Dropped 3 upstreamed musl patches. Tested build on musl as:
    $ nix-build --arg crossSystem '(import ./. {}).lib.systems.examples.ppc64-musl' -A elfutils
- Enabled tests (all pass on x86_64-linux).
- Added optional zstd depend.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/139196
base-commit: 194b50aba82cf02ab65513da4224bdc988bf9bc1
