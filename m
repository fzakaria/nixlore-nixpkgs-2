From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell language server fails to build on aarch64-darwin
Date: Tue, 04 Oct 2022 09:36:25 +0000
Message-ID: <194367.c1266672614@nixpkgs.nixlore.dev>
In-Reply-To: <194367@nixpkgs.nixlore.dev>
References: <194367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194367#issuecomment-1266672614
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this has come up on reddit already, but I will repeat parts of my answer here, becaus reddit. https://www.reddit.com/r/haskell/comments/xpjibu/comment/iq64vkp/

Sorry you are having such a bad time. Sadly I have no clue about darwin or debugging capabilities for it.

For a temporary workaround, I would accept a PR which disables the broken plugin(s) on M1, assuming it’s a package specific problem.

The reddit user mentions it could be an outdated clang version, I have no clue if that assessments has any merits …
