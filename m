From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] baresip: use cmake for configurePhase, fixes cross
Date: Sun, 26 Feb 2023 23:16:09 +0000
Message-ID: <218525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218525
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Although baresip is a cmake-based project, our expression was not using cmake for the configurePhase.  This commit causes it to do so, which fixes cross-compilation for this package.

Incorporates:
- https://github.com/NixOS/nixpkgs/pull/218518
- https://github.com/NixOS/nixpkgs/pull/218520
- https://github.com/NixOS/nixpkgs/pull/218522
- https://github.com/NixOS/nixpkgs/pull/218521
- https://github.com/NixOS/nixpkgs/pull/218523

Closes #220762

###### Things done

- Built on platform(s)
  - [x] aarch64-linux (cross from x86_64-linux)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/218525
base-commit: afa750757458af6f6e32818cca3ac56f7297aad5
