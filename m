From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] librem: use cmake for configurePhase
Date: Sun, 26 Feb 2023 23:06:32 +0000
Message-ID: <218520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218520
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Although librem is a cmake-based project, our expression for this library does not currently use cmake for the configurePhase.  This commit causes it to do so.

This is necessary to get downstream libre and baresip to cross-compile.

Incorporates:

- https://github.com/NixOS/nixpkgs/pull/218518

###### Things done

- Built on platform(s)
  - [x] aarch64-linux (cross from x86_64-linux)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/218520
base-commit: a4c8109f60bf61a7f77f0bb580c6411cf794f0bb
