From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-modules/generic-builder.nix: use mktemp instead of TMPDIR
Date: Tue, 10 May 2022 11:06:48 +0000
Message-ID: <171685.r967579748@nixpkgs.nixlore.dev>
In-Reply-To: <171685@nixpkgs.nixlore.dev>
References: <171685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171685#pullrequestreview-967579748
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think this is okay, it pollutes the temporary directory in case of interactive usage, but this was also the case before this change.

Reviewed-by: sternenseemann <sternenseemann@users.noreply.github.com>
