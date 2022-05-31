From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qdigidoc: Drop unused darkhttpd dependency
Date: Tue, 31 May 2022 23:08:13 +0000
Message-ID: <175659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175659
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introduced in 4b61b7814ee "qdigidoc: fetch TSL info" without further
information or direct use in default.nix.

Neither DigiDoc4-Client sources nor other distribution packages contain
any reference to darkhttpd whatsoever.

@mmahut @ryanartecona

---
GitHub: https://github.com/NixOS/nixpkgs/pull/175659
base-commit: 28f5a2f2ebe38f3d8057456cbe55e7a175f24f30
