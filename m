From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [20.09] nixUnstable: 2.4pre20201205_a5d85d0 -> 2.4pre20210308_1c0e3e4, hydra-unstable: 2020-10-20 -> 2021-03-10
Date: Thu, 11 Mar 2021 15:52:26 +0000
Message-ID: <115947.c796836658@nixpkgs.nixlore.dev>
In-Reply-To: <115947@nixpkgs.nixlore.dev>
References: <115947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115947#issuecomment-796836658
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not in Nixpkgs perhaps. For a simple package like lowdown, isn't it just as easy to duplicate it, so we have a `lowdown_0_8` package next to the old `lowdown`?

FWIW the lowdown library is pretty seldomly used where the lowdown utility and nix are the only known downstream users to the library's author afaik. But agreed, a `lowdown_0_8` attribute would be the cleaner solution.
