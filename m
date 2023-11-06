From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] release: cache all insecure packages except the worse ones
Date: Mon, 06 Nov 2023 23:30:34 +0000
Message-ID: <233028.c1797029636@nixpkgs.nixlore.dev>
In-Reply-To: <233028@nixpkgs.nixlore.dev>
References: <233028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233028#issuecomment-1797029636
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@delroth expressed explizit interest in this in his wishlist and I think, too, that without this, we cannot properly label insecure packages which take longer to compile or are dependencies of other things.

So in reality anything that is a dependency of a browser can never be marked with a vulnerability and we need to get away from that. (Unless we want people to compile the browser which we don't want to)
