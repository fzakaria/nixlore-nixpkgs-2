From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.cython: restrict patch to python versions where the API exists
Date: Fri, 28 Oct 2022 16:06:57 +0000
Message-ID: <198302.c1295177428@nixpkgs.nixlore.dev>
In-Reply-To: <198302@nixpkgs.nixlore.dev>
References: <198302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198302#issuecomment-1295177428
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, the original patch (the one that would be removed if this PR were merged right now) was committed as https://github.com/cython/cython/commit/f781880b6780117660b2026caadf4a6d7905722f. I'm pointing this out because the patch is currently fetched from Sage's repository, which might make code archaeology unnecessarily hard.

Since the 2019 date on the above commit may be surprising, note that both patches were committed to Cython master, which eventually will become Cython 3.0. Since November 2018, Cython releases come from the `0.29.x` branch.
