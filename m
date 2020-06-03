From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Add {pkgsMusl,pkgsStatic}.stdenv to build on hydra
Date: Wed, 03 Jun 2020 17:11:57 +0000
Message-ID: <89425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89425
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We've broken Musl stdenv quite a few times, so it makes sense to make build it and block the channel.

Musl has become quite mainstream and more and more things depend on it.

I've hit this since I'd like for patchelf to build against musl on CI for regression testing.

Fixes #81137

---
GitHub: https://github.com/NixOS/nixpkgs/pull/89425
base-commit: 872fedd19244107c14b6b3e340c8d34270e5a309
