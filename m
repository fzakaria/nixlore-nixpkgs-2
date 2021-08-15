From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hasura graphql-engine: 1.0.0 -> 2.0.5
Date: Sun, 15 Aug 2021 13:53:06 +0000
Message-ID: <133621.c899054063@nixpkgs.nixlore.dev>
In-Reply-To: <133621@nixpkgs.nixlore.dev>
References: <133621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133621#issuecomment-899054063
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I did some stuff. sadly I was not able to get rid of the patch, so it will stay for now, until either a fix becomes upstream available or someone figures out whats actually wrong :D 
there was also a new release (2.0.6) but there were new build errors which I haven't figured out yet (maybe another dep needs to be vendored?)
Also the version of graphql-engine seems to be hardcoded to 1.0.0 in the upstream cabal file. Not sure how to continue there. Help and Reviews are appreciated
