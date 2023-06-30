From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rss-bridge: add config option
Date: Fri, 30 Jun 2023 13:43:23 +0000
Message-ID: <223148.c1614672008@nixpkgs.nixlore.dev>
In-Reply-To: <223148@nixpkgs.nixlore.dev>
References: <223148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223148#issuecomment-1614672008
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dawidsowa Could you have a look at this? The `whitelist.txt` was recently [deprecated](https://github.com/RSS-Bridge/rss-bridge/commit/0a8fe57003e3247f063465c21555609b82a136d7), so supporting the configuration options is slightly more important now.

An alternative would be to use environment variables, but the en- and decoding might cause errors.
