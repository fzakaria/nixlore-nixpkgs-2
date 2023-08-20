From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Woodpecker improvements
Date: Sun, 20 Aug 2023 20:14:16 +0000
Message-ID: <249964.c1685380828@nixpkgs.nixlore.dev>
In-Reply-To: <249964@nixpkgs.nixlore.dev>
References: <249964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249964#issuecomment-1685380828
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> we should probably add a test since the modules are growing in complexity.

Unfortunately, testing the agent itself makes little sense.

And we can't really test the server AFAIK, as it needs to be provided a token from Gitea in order to register itself. This can't be provided at evaluation time in the tests, as it needs a pre-existing instance running.
