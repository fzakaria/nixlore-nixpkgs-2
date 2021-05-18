From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphite2: pull in libgcc if not using gcc for compilation
Date: Tue, 18 May 2021 11:00:35 +0000
Message-ID: <123420.c843072956@nixpkgs.nixlore.dev>
In-Reply-To: <123420@nixpkgs.nixlore.dev>
References: <123420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123420#issuecomment-843072956
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @NixOS/darwin-maintainers should the `gccStdenv` changes work fine for macOS builds?

See also #123421. I've confirmed that at the very least the change is required to make `libgcc` build on macOS again.

The PR is in master, I'll rebase this PR when the merge master into staging automation has run.
