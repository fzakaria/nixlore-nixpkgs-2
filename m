From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qdigidoc: Wrap just once
Date: Sun, 29 May 2022 23:21:56 +0000
Message-ID: <175376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175376
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Merge `LD_LIBRARY_PATH` fixing into the automatic Qt wrapping hook.
Otherwise `argv[0]` ends up as ".qdigidoc4-wrapped" due extra wrapping.

@mmahut @yana

---
GitHub: https://github.com/NixOS/nixpkgs/pull/175376
base-commit: 85572bc862c26f4b5b49aadf47934f0b68f073d4
