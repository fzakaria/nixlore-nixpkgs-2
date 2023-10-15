From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xvfb-run: only set fontconfig if not specified
Date: Sun, 15 Oct 2023 16:32:21 +0000
Message-ID: <260841.c1763441021@nixpkgs.nixlore.dev>
In-Reply-To: <260841@nixpkgs.nixlore.dev>
References: <260841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260841#issuecomment-1763441021
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @pennae documentation build GHA fails at trying to checkout a different Pull Request, any ideas?

looks unrelated to docs. from what we're seeing we're going to guess that github identifies action runs with PR head commits, maybe amending the commit (even just to change the timestamps) will clean up this mess.
