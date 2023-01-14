From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: copy libgcc_s.so from .lib output if it exists
Date: Sat, 14 Jan 2023 08:47:59 +0000
Message-ID: <209055.c1382693813@nixpkgs.nixlore.dev>
In-Reply-To: <209055@nixpkgs.nixlore.dev>
References: <209055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209055#issuecomment-1382693813
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gmp-with-cxx-6.2.1` crashes when `$ nix build -f lib/tests/release.nix` is ran. Looking at the test details.
