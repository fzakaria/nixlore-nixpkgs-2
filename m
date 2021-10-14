From: "q3k" <q3k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trellis: Revert removal of CMAKE_INSTALL_DATADIR
Date: Thu, 14 Oct 2021 18:12:19 +0000
Message-ID: <141602.c943600932@nixpkgs.nixlore.dev>
In-Reply-To: <141602@nixpkgs.nixlore.dev>
References: <141602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141602#issuecomment-943600932
X-GitHub-Login: q3k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For a regression test, maybe something like trying to ecppack a basecfg?

`${trellis}/bin/ecppack ${trellis}/share/trellis/misc/basecfgs/empty_lfe5u-85f.config /tmp/test.bin`

That fails on current master, but works otherwise.
