From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.loguru: unbreak
Date: Tue, 23 Mar 2021 21:30:49 +0000
Message-ID: <117381.c805276583@nixpkgs.nixlore.dev>
In-Reply-To: <117381@nixpkgs.nixlore.dev>
References: <117381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117381#issuecomment-805276583
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The tests for python39Packages.loguru fail.

What do you think the best way to fix this is? Upstream doesn't support python3.9 in this release, but do in master, and there are ~3+ patches I think in the git history with commit messages suggesting that they add support. If it were just one commit, I'd pull it in as a patch, but I think we mind as well wait for the next release? (Upstream is very active.) Not sure though.
