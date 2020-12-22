From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/restic: add repositoryFile option
Date: Tue, 22 Dec 2020 15:38:15 +0000
Message-ID: <107404.c749604869@nixpkgs.nixlore.dev>
In-Reply-To: <107404@nixpkgs.nixlore.dev>
References: <107404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107404#issuecomment-749604869
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While writing integration tests for this (and the rest-server module in general, which is why I would do them in a different pull request), I noticed that in version 0.11.0 restic does not support `init` with `--repository-file`. This was fixed in https://github.com/restic/restic/commit/d857fb6e59bc39d51cba4c031bc4071b5da909d8.

I’m not sure how to proceed now:

 * apply the fix as a patch to the restic package
 * mark this PR as WIP and wait until the next restic release
 * document this behaviour so users know they have to initialise the repository manually
