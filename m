From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: matrix-synapse build failes because of prometheus-client dependency
Date: Tue, 08 Dec 2020 21:54:58 +0000
Message-ID: <106389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106389
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`matrix-synapse` requires python-prometheus-client >0.4.0 and <0.9.0.

This will be fixed in Matrix [1.24.0](https://github.com/matrix-org/synapse/pull/8875).

**To Reproduce**
Steps to reproduce the behavior:
1. nix-build -A matrix-synapse on

---
GitHub: https://github.com/NixOS/nixpkgs/issues/106389
