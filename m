From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustc: not reproducible
Date: Thu, 04 May 2023 10:59:49 +0000
Message-ID: <229858.c1534558994@nixpkgs.nixlore.dev>
In-Reply-To: <229858@nixpkgs.nixlore.dev>
References: <229858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229858#issuecomment-1534558994
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks reproducible on arch and guix (not sure if this is consistent or luck)
https://tests.reproducible-builds.org/archlinux/extra/rust/rust-1:1.69.0-2-x86_64.pkg.tar.zst.html
https://data.guix.gnu.org/gnu/store/3xxcmfvyfl5q6rfdmys8vlm18sf899rr-rust-1.60.0
Not on debian
https://tests.reproducible-builds.org/debian/rb-pkg/unstable/amd64/rustc.html
