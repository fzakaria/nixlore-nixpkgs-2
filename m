From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] sage: adapt eclib test expected output, revert cypari2 update
Date: Mon, 01 Mar 2021 12:56:49 +0000
Message-ID: <114747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114747
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
eclib was updated in #114425, but the test output changed slightly. Upstream is still on eclib 20190909, so I cannot just import an upstream patch.

Should unbreak sage. I've verified that the test outputs are the same up to minor formatting changes.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/114747
base-commit: d80850806d60e62c2a8189bc62e373a3facae442
