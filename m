From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildDunePackage: Use dune 2 by default
Date: Sat, 12 Mar 2022 10:31:39 +0000
Message-ID: <163766.c1065858501@nixpkgs.nixlore.dev>
In-Reply-To: <163766@nixpkgs.nixlore.dev>
References: <163766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163766#issuecomment-1065858501
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dune version is independent of the OCaml version if I understand it correctly. I feel like we should much rather bite the bullet and change the default value of `useDune2` to `true` and migrate all existing expressions over, explicitly marking the ones that still need dune 1. If we're able to do that migration with no regressions, that should be fine for 22.05 with a changelog entry.
