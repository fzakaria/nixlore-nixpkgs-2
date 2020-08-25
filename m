From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] stdenv/native: provide patchelf on linux
Date: Tue, 25 Aug 2020 22:57:39 +0000
Message-ID: <96318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96318
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This provides consistency with the pure stdenv, which provides
patchelf this way. Native stdenv can always just manually install
patchelf on their system, but like xz, it’s unlikely to be provided in
/usr/bin/. In addition, it’s not even in the RHEL7 repos.

Still wip, because i need a chance to test it on my setup; it's a mass rebuild :(

---
GitHub: https://github.com/NixOS/nixpkgs/pull/96318
base-commit: e6ec21dfa3feaafccf90a5234d4f0b5c3a48cddb
