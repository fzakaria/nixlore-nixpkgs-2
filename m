From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lemmy Caddy Config broken (does not serve static files)
Date: Fri, 11 Aug 2023 13:23:02 +0000
Message-ID: <247978.c1674789722@nixpkgs.nixlore.dev>
In-Reply-To: <247978@nixpkgs.nixlore.dev>
References: <247978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247978#issuecomment-1674789722
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you're right, I had a look at the docs, and indeed, this needs a new block
https://caddyserver.com/docs/caddyfile/directives/handle_path
(handle_path is just handle with `uri strip /prefix`)
Would you mind making a PR to add the other block ?
(no worries if you are busy or unavailable, just let me know).
