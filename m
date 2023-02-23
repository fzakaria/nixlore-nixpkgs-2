From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nodejs: 14.21.2 -> 14.21.3, 16.19.0 -> 16.19.1, 18.14.0 -> 18.14.1, 19.6.0 -> 19.6.1
Date: Thu, 23 Feb 2023 16:43:59 +0000
Message-ID: <216771.c1442095156@nixpkgs.nixlore.dev>
In-Reply-To: <216771@nixpkgs.nixlore.dev>
References: <216771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216771#issuecomment-1442095156
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's not the biggest bother for me personally, but I do notice people in Matrix and Discord and such end up rebuilding Node.js to test their PR so I brought it up

I think it's probably best to spread awareness that master is not the best PR base — putting every big package through staging would mean that lots more updates take several weeks longer to reach users, which I think would cause more annoyance overall.  (Plus, more packages coming through staging means more work for us to do when trying to stabilize a new staging-next, which is already a scarily big job.)

> Also nixpkgs-review defaults to building from `master` so I do have to manually get it to retarget against another branch sometimes because of that (but obviously that can also be worked around)

Or changed, if upstream is open to it!
