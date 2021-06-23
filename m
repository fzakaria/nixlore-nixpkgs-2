From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add a fourth hint for `nix run`
Date: Wed, 23 Jun 2021 20:18:31 +0000
Message-ID: <117842.c867129789@nixpkgs.nixlore.dev>
In-Reply-To: <117842@nixpkgs.nixlore.dev>
References: <117842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117842#issuecomment-867129789
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't like this change. I'd much rather see this warning instruct people on how to do the right thing with pure-eval, rather than just encouraging more indirect overriding of internal behavior.

I can see it now - someone will do this and then wind up including more impurity than they'd wanted to and then being confused why allowing unfree with `--impure` is somehow causing overlays to be loaded, etc.
