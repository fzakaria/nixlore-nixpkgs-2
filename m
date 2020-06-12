From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: deterministic .desktop file
Date: Fri, 12 Jun 2020 15:57:44 +0000
Message-ID: <89179.c643349645@nixpkgs.nixlore.dev>
In-Reply-To: <89179@nixpkgs.nixlore.dev>
References: <89179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89179#issuecomment-643349645
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> HM can generate a home-manager.desktop file but unless you reference that from the NixOS configuration or patch display managers they won't find it.

That should be possible with the `services.xserver.displayManager.session` option, I think.

I'm closing this PR. IMO the new option added to home-manager by @alexarice is good enough and solves the problem I had. Feel free to reopen if you think otherwise.

Thanks @primeos , @alexarice and @rycee for all your comments, it was a really interesting conversation
