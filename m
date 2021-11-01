From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeRustPlatform: allow to easily override stdenv
Date: Mon, 01 Nov 2021 18:12:48 +0000
Message-ID: <144143.r794506129@nixpkgs.nixlore.dev>
In-Reply-To: <144143@nixpkgs.nixlore.dev>
References: <144143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144143#pullrequestreview-794506129
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested with

- `nix build -L https://github.com/lovesegfault/nixpkgs/archive/make-rust-platform-stdenv-redux.tar.gz#pkgsCross.aarch64-multiplatform.ripgrep.cargoDeps`
- `nix build -L https://github.com/lovesegfault/nixpkgs/archive/make-rust-platform-stdenv-redux.tar.gz#pkgsCross.aarch64-multiplatform.ripgrep`
- `nix build -L https://github.com/lovesegfault/nixpkgs/archive/make-rust-platform-stdenv-redux.tar.gz#pkgsCross.aarch64-multiplatform.agate`
- `nix build -L https://github.com/lovesegfault/nixpkgs/archive/make-rust-platform-stdenv-redux.tar.gz#pkgsCross.aarch64-multiplatform.ripgrep --rebuild`

(had to do the rebuild since they just came from my local cache)

LGTM

Reviewed-by: Mindavi <Mindavi@users.noreply.github.com>
