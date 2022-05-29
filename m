From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meilisearch: 0.23.1 -> 0.28.1
Date: Sun, 29 May 2022 04:15:34 +0000
Message-ID: <170534.c1140374130@nixpkgs.nixlore.dev>
In-Reply-To: <170534@nixpkgs.nixlore.dev>
References: <170534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170534#issuecomment-1140374130
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it's one of the dependencies that fails to compile.
When I posted something about it, it seemed it might have been related to the fact that we vendor dependencies. I tested compilation without vendoring and it was fine.
The dependency in question is quite old and hasn't received updates in a while, so it makes me think that this won't be solved anytime soon. However, I'll be re-trying with every new version that comes out to see if the problem is solved.
When I get something working, I'll take this MR out of draft.
