From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stdenv: add uutils-coreutils stdenv
Date: Wed, 16 Jun 2021 07:43:16 +0000
Message-ID: <116274.c862131908@nixpkgs.nixlore.dev>
In-Reply-To: <116274@nixpkgs.nixlore.dev>
References: <116274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116274#issuecomment-862131908
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Attempting to build more packages:

- [x] chromium
- [x] i3 (`meson.build:128:60: ERROR: Program or command '[' not found or not executable`)
- [ ] firefox (evaluation error `wrapper called with unexpected argument 'stdenv'`)
- [x] nix (14 out of 56 tests failed, lots of them about `chmod: Operation not permitted (os error 1)`)
- [x] vlc (succeeds but `touch: Unable to parse date: @1`)
- [ ] mpv (fails because of a evaluation error `wrapper called with unexpected argument 'stdenv'`)
- [x] rustc http://ix.io/3q6m
- [ ] minetest (`cp: '/nix/store/.../misc/minetest-icon.ico' -> 'source/misc/minetest-icon.ico': Permission denied (os error 13)`)
- [ ] zeroad (evaluation error `wrapper called with unexpected argument 'stdenv'`)
- [x] nodejs
- [x] coq
- [x] qutebrowser
