From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gupnp: revert #128538
Date: Mon, 28 Jun 2021 19:39:00 +0000
Message-ID: <128543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128543
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#128448 since it causes issues building the linuxKernel (5.12.13; in https://github.com/NixOS/nixpkgs/pull/128538 ) and author commented that the merge request wasn't ready. ( https://github.com/NixOS/nixpkgs/pull/128448#issuecomment-869854683 )

---
GitHub: https://github.com/NixOS/nixpkgs/pull/128543
base-commit: e87001bbc0afec6561212473c7b2466fb74ad848
