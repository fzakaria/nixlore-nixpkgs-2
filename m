From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Sat, 18 Feb 2023 06:19:48 +0000
Message-ID: <209870.c1435497342@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1435497342
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If those PRs merge, the only commits remaining in this PR will be one-liners and:
- [stdenv: Nix-driven bootstrap of gcc](https://github.com/NixOS/nixpkgs/pull/209870/commits/7660373f5609192ef05091bfd61c6ed62c874078), which implements the first compile (`xgcc`) of gcc's bootstrap process, and the changes to stdenv to accomodate that.  It's still fairly large, but no longer gigantic: 584 lines, about half of which are comments.
- [pkgs/test/stdenv: add gcc-stageCompare](https://github.com/NixOS/nixpkgs/pull/209870/commits/3b861e82395fb5401c22a4e1396fec2b79d39565), which reimplements the third compile of gcc's bootstrap process as well as the hash-and-compare sanity check that it does
- [fix emacs breakage](https://github.com/NixOS/nixpkgs/pull/209870/commits/df9f64d217e66240d5f7b3267eaf49de6d6c1c13), so CI won't fail
