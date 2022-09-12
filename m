From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liblqr: fix compilation on x86_64_darwin
Date: Mon, 12 Sep 2022 06:49:24 +0000
Message-ID: <190741.c1243291529@nixpkgs.nixlore.dev>
In-Reply-To: <190741@nixpkgs.nixlore.dev>
References: <190741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190741#issuecomment-1243291529
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not without changing derivation hashes AFAIK.

On staging there's not a couple weeks without a stdenv rebuild.  It seems likely that most of these are visible in current staging-next already (PR #188284) or at least the next one that should follow soon.  On 22.05 such regressions are better visible due to less "noise" from other regressions, but huge rebuilds are less common, too.  Though it would be easy to rebuild (rehash) everything by some "meaningless" change.
