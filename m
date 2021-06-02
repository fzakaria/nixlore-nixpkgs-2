From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Pacakges.awscrt: only pull in GCC on aarch64-linux
Date: Wed, 02 Jun 2021 23:11:13 +0000
Message-ID: <125434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125434
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

On aarch64-darwin we can't build GCC10 (yet) and the LLVM version in the stdenv is good enough for this package anyway. This PR restricts that optional package dependency further.

###### Things done

- [x] tested on aarch64-darwin
- [x] tested on aarch64-linux

---
GitHub: https://github.com/NixOS/nixpkgs/pull/125434
base-commit: 2a1c29ef4bacac06f9b677931027bf053952618c
