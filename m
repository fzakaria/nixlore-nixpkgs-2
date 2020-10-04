From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.wxPython: fix build on darwin
Date: Sun, 04 Oct 2020 21:43:09 +0000
Message-ID: <99586.c703320391@nixpkgs.nixlore.dev>
In-Reply-To: <99586@nixpkgs.nixlore.dev>
References: <99586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99586#issuecomment-703320391
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah that is odd with the cflags. Also, why are those frameworks in nativeBuildInputs rather than buildInputs?

macos 10.14:
Result of `nixpkgs-review pr 99586` [1](https://github.com/Mic92/nixpkgs-review)

  7 packages marked as broken and skipped:

- gnuradio
- gnuradio-with-packages
- gr-ais
- gr-nacl
- gr-osmosdr
- gr-rds
- grass

  3 packages failed to build:

- plover.stable
- python27Packages.runsnakerun
- python27Packages.squaremap

  3 packages built:

- python27Packages.wxPython (python27Packages.wxPython30)
- torchat
- winpdb
