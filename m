From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] haskellPackages: update stackage and hackage
Date: Sun, 21 Nov 2021 13:48:06 +0000
Message-ID: <146621.c974821023@nixpkgs.nixlore.dev>
In-Reply-To: <146621@nixpkgs.nixlore.dev>
References: <146621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146621#issuecomment-974821023
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> HNix has Linux x64 marked - but linked there 158852562 build is all good.

Yeah, that observation is correct. There was a flaky test failing, causing a lot of failures, but restarting the jobs resolved this.
