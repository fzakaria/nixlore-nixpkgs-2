From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows: add auto label merge conflicts
Date: Sun, 04 Oct 2020 20:28:33 +0000
Message-ID: <99064.c703311578@nixpkgs.nixlore.dev>
In-Reply-To: <99064@nixpkgs.nixlore.dev>
References: <99064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99064#issuecomment-703311578
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The stale bot ignores bots: https://github.com/probot/stale/blob/e3c53ebf879cccaf856fba1602fdd67f878c3ee3/index.js#L24
so we need to make sure the auto label bot is also marked as such.
