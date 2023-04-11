From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Tue, 11 Apr 2023 17:48:46 +0000
Message-ID: <209870.c1503839083@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1503839083
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since github still (in 2023) does not have proper discussion threads, please open an issue for each separate breakage and reference it here.  Without threads it is a mess to track what is fixed and what still needs fixing.

I've collapsed the comments that I believe have been fixed; if I was wrong, please open an issue.

- [x] `pkgsCross.armv7l-linux.stdenv` [breakage](https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1501201452)
  - Fixed by https://github.com/NixOS/nixpkgs/pull/225595
- [x] https://github.com/NixOS/nixpkgs/issues/225779
  - Fixed by https://github.com/NixOS/nixpkgs/pull/225846
- [x] https://github.com/NixOS/nixpkgs/issues/225780
  - Fixed by https://github.com/NixOS/nixpkgs/pull/225846
- [ ] https://github.com/NixOS/nixpkgs/issues/225963
  - [x] https://github.com/oxalica/rust-overlay/issues/121
    - Single-issue fix in https://github.com/oxalica/rust-overlay/pull/122
  - [ ] [Possible second occurrence](https://github.com/NixOS/nixpkgs/pull/225846#issuecomment-1509472651) (awaiting detailed bug report)
