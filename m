From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Stdenv setup test
Date: Wed, 11 Aug 2021 05:22:40 +0000
Message-ID: <132490.c896509870@nixpkgs.nixlore.dev>
In-Reply-To: <132490@nixpkgs.nixlore.dev>
References: <132490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132490#issuecomment-896509870
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems there are 20 new failures but 12 newly passing ones
https://hydra.nixos.org/eval/1693558?compare=1692843#tabs-now-fail

Some of the failures look they are due to time out.
From some of the hard failures, I've looked at the logs of a few but couldn't find anything linked to this PR.
https://hydra.nixos.org/build/149685699/nixlog/2
https://hydra.nixos.org/build/149685620/nixlog/2
https://hydra.nixos.org/build/149709576/nixlog/2
https://hydra.nixos.org/build/149701857/nixlog/2
https://hydra.nixos.org/build/149681561/nixlog/2

@vcunat I'm a little new to this, am I missing something or are those PRs fine to merge ?
